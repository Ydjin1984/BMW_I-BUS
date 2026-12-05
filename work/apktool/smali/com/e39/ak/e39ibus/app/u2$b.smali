.class public final Lcom/e39/ak/e39ibus/app/u2$b;
.super Ljava/util/TimerTask;
.source "SportMode.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/u2;->c3()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/u2;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/u2;)V
    .locals 0

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/u2$b;->b:Lcom/e39/ak/e39ibus/app/u2;

    .line 1
    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/e39/ak/e39ibus/app/u2;)V
    .locals 0

    invoke-static {p0}, Lcom/e39/ak/e39ibus/app/u2$b;->b(Lcom/e39/ak/e39ibus/app/u2;)V

    return-void
.end method

.method private static final b(Lcom/e39/ak/e39ibus/app/u2;)V
    .locals 13

    const-wide v0, 0x2d5e6f9f38230125L    # 3.7353320703543495E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->i2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v1

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lcom/github/anastr/speedviewlib/a;->A(Lcom/github/anastr/speedviewlib/a;IJILjava/lang/Object;)V

    .line 2
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->h2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v7

    invoke-static {v7}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x2

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lcom/github/anastr/speedviewlib/a;->A(Lcom/github/anastr/speedviewlib/a;IJILjava/lang/Object;)V

    .line 3
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->f2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v0

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/github/anastr/speedviewlib/a;->A(Lcom/github/anastr/speedviewlib/a;IJILjava/lang/Object;)V

    .line 4
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->j2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v6

    invoke-static {v6}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const/4 v10, 0x2

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lcom/github/anastr/speedviewlib/a;->A(Lcom/github/anastr/speedviewlib/a;IJILjava/lang/Object;)V

    .line 5
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->b2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v0

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-static/range {v0 .. v5}, Lcom/github/anastr/speedviewlib/a;->A(Lcom/github/anastr/speedviewlib/a;IJILjava/lang/Object;)V

    .line 6
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->d2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v6

    invoke-static {v6}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-static/range {v6 .. v11}, Lcom/github/anastr/speedviewlib/a;->A(Lcom/github/anastr/speedviewlib/a;IJILjava/lang/Object;)V

    .line 7
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->e2()Lcom/github/anastr/speedviewlib/PointerSpeedometer;

    move-result-object v0

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-static/range {v0 .. v5}, Lcom/github/anastr/speedviewlib/a;->A(Lcom/github/anastr/speedviewlib/a;IJILjava/lang/Object;)V

    const/4 v0, 0x1

    .line 8
    invoke-virtual {p0, v0}, Lcom/e39/ak/e39ibus/app/u2;->C3(Z)V

    .line 9
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 10
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/u2;->v2()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-static {v1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    const v2, 0x7f1201e2

    invoke-virtual {p0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/e39/ak/e39ibus/app/u2;->D3(Z)V

    :cond_0
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2$b;->b:Lcom/e39/ak/e39ibus/app/u2;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2$b;->b:Lcom/e39/ak/e39ibus/app/u2;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/u2$b;->b:Lcom/e39/ak/e39ibus/app/u2;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->u1()Landroidx/fragment/app/e;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/u2$b;->b:Lcom/e39/ak/e39ibus/app/u2;

    new-instance v2, Lcom/e39/ak/e39ibus/app/k0;

    invoke-direct {v2, v1}, Lcom/e39/ak/e39ibus/app/k0;-><init>(Lcom/e39/ak/e39ibus/app/u2;)V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 3
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

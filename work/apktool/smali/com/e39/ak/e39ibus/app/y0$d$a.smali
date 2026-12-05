.class Lcom/e39/ak/e39ibus/app/y0$d$a;
.super Ljava/lang/Object;
.source "CD_Changer_Fragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/y0$d;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/y0$d;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/y0$d;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/y0$d$a;->b:Lcom/e39/ak/e39ibus/app/y0$d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/x0;->a:Z

    if-nez v0, :cond_2

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/y0$d$a;->b:Lcom/e39/ak/e39ibus/app/y0$d;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/y0$d;->b:Lcom/e39/ak/e39ibus/app/y0;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-wide v1, 0x2d5e85dc38230125L    # 3.7459931837492546E-90

    .line 3
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 4
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->o0()Z

    move-result v1

    const-wide/16 v2, 0x7d0

    if-eqz v1, :cond_1

    .line 5
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/y0$d$a;->b:Lcom/e39/ak/e39ibus/app/y0$d;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/y0$d;->b:Lcom/e39/ak/e39ibus/app/y0;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-static {v1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/y0$d$a;->b:Lcom/e39/ak/e39ibus/app/y0$d;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/y0$d;->b:Lcom/e39/ak/e39ibus/app/y0;

    const v5, 0x7f1201c2

    invoke-virtual {v4, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5e85c938230125L    # 3.745957603008959E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v4, 0x2d5e85c438230125L    # 3.7459482396562495E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 6
    sget-object v0, Lcom/e39/ak/e39ibus/app/f1/a;->e:[I

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 7
    new-instance v0, Lcom/e39/ak/e39ibus/app/e1;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/y0$d$a;->b:Lcom/e39/ak/e39ibus/app/y0$d;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/y0$d;->b:Lcom/e39/ak/e39ibus/app/y0;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/y0$d$a;->b:Lcom/e39/ak/e39ibus/app/y0$d;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/y0$d;->b:Lcom/e39/ak/e39ibus/app/y0;

    const v2, 0x7f1200ce

    invoke-virtual {v1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/y0$d$a;->b:Lcom/e39/ak/e39ibus/app/y0$d;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/y0$d;->b:Lcom/e39/ak/e39ibus/app/y0;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-wide v1, 0x2d5e85c338230125L    # 3.7459463669857076E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5e85b438230125L    # 3.7459182769275795E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 9
    :cond_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/y0$d$a;->b:Lcom/e39/ak/e39ibus/app/y0$d;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/y0$d;->b:Lcom/e39/ak/e39ibus/app/y0;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 10
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    .line 11
    new-instance v1, Lcom/e39/ak/e39ibus/app/y0$d$a$a;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/y0$d$a$a;-><init>(Lcom/e39/ak/e39ibus/app/y0$d$a;)V

    .line 12
    invoke-virtual {v0, v1, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    goto :goto_0

    .line 13
    :cond_1
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/y0$d$a;->b:Lcom/e39/ak/e39ibus/app/y0$d;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/y0$d;->b:Lcom/e39/ak/e39ibus/app/y0;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 14
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    .line 15
    new-instance v1, Lcom/e39/ak/e39ibus/app/y0$d$a$b;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/y0$d$a$b;-><init>(Lcom/e39/ak/e39ibus/app/y0$d$a;)V

    .line 16
    invoke-virtual {v0, v1, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 17
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 18
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/y0$d$a;->b:Lcom/e39/ak/e39ibus/app/y0$d;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/y0$d;->b:Lcom/e39/ak/e39ibus/app/y0;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/y0;->j0:Lcom/e39/ak/e39ibus/app/x0;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/x0;->m()V

    :cond_2
    return-void
.end method

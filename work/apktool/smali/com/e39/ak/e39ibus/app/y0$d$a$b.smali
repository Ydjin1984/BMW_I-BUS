.class Lcom/e39/ak/e39ibus/app/y0$d$a$b;
.super Ljava/util/TimerTask;
.source "CD_Changer_Fragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/y0$d$a;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/y0$d$a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/y0$d$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/y0$d$a$b;->b:Lcom/e39/ak/e39ibus/app/y0$d$a;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/y0$d$a$b;->b:Lcom/e39/ak/e39ibus/app/y0$d$a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/y0$d$a;->b:Lcom/e39/ak/e39ibus/app/y0$d;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/y0$d;->b:Lcom/e39/ak/e39ibus/app/y0;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    const-class v2, Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10000000

    .line 2
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/y0$d$a$b;->b:Lcom/e39/ak/e39ibus/app/y0$d$a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/y0$d$a;->b:Lcom/e39/ak/e39ibus/app/y0$d;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/y0$d;->b:Lcom/e39/ak/e39ibus/app/y0;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 4
    :goto_0
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    return-void
.end method

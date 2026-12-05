.class Lcom/e39/ak/e39ibus/app/t1/d$l$a;
.super Ljava/lang/Object;
.source "V7StatusFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/t1/d$l;->onLongClick(Landroid/view/View;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/t1/d$l;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/d$l;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/d$l$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const/4 v0, 0x1

    .line 1
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    .line 2
    invoke-static {}, Lcom/e39/ak/e39ibus/app/t1/c;->h()V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d$l$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$l;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/d$l;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/d;->A0:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-wide v1, 0x2d5edf3838230125L    # 3.78883239506523E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d$l$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$l;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/d$l;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/d;->A0:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-wide v3, 0x2d5edf2838230125L    # 3.78880243233656E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-wide/16 v0, 0x64

    .line 5
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 6
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 7
    :goto_0
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    if-eqz v0, :cond_0

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d$l$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$l;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/d$l;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/d;->z0:Lcom/e39/ak/e39ibus/app/e1;

    const v3, 0x7f1203eb

    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto :goto_1

    .line 9
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d$l$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$l;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/d$l;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/d;->z0:Lcom/e39/ak/e39ibus/app/e1;

    const v3, 0x7f1203ec

    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    .line 10
    :goto_1
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    return-void
.end method

.class Lcom/e39/ak/e39ibus/app/t1/d$s$a;
.super Ljava/lang/Object;
.source "V7StatusFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/t1/d$s;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/t1/d$s;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/d$s;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/d$s$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$s;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const/4 v0, 0x1

    .line 1
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    .line 2
    invoke-static {}, Lcom/e39/ak/e39ibus/app/t1/c;->j()V

    const-wide/16 v0, 0x32

    .line 3
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 4
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 5
    :goto_0
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    if-eqz v0, :cond_0

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d$s$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$s;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/d$s;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/d;->z0:Lcom/e39/ak/e39ibus/app/e1;

    const v2, 0x7f1200de

    invoke-virtual {v0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto :goto_1

    .line 7
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d$s$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$s;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/d$s;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/t1/d;->z0:Lcom/e39/ak/e39ibus/app/e1;

    const v2, 0x7f1200df

    invoke-virtual {v0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    :goto_1
    const/4 v0, 0x0

    .line 8
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    return-void
.end method

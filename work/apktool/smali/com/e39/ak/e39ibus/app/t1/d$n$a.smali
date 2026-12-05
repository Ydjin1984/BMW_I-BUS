.class Lcom/e39/ak/e39ibus/app/t1/d$n$a;
.super Ljava/lang/Object;
.source "V7StatusFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/t1/d$n;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/t1/d$n;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/d$n;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/d$n$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$n;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v0, 0x0

    .line 1
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->d0:Z

    const/4 v1, 0x1

    .line 2
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    .line 3
    invoke-static {}, Lcom/e39/ak/e39ibus/app/t1/c;->z()V

    const-wide/16 v1, 0x64

    .line 4
    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 5
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 6
    :goto_0
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    if-eqz v1, :cond_0

    .line 7
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/d$n$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$n;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/t1/d$n;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/t1/d;->z0:Lcom/e39/ak/e39ibus/app/e1;

    const v3, 0x7f120403

    invoke-virtual {v1, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto :goto_1

    .line 8
    :cond_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/d$n$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$n;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/t1/d$n;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/t1/d;->z0:Lcom/e39/ak/e39ibus/app/e1;

    const v3, 0x7f120404

    invoke-virtual {v1, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    .line 9
    :goto_1
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    return-void
.end method

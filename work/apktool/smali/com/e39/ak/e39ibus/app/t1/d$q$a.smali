.class Lcom/e39/ak/e39ibus/app/t1/d$q$a;
.super Ljava/lang/Object;
.source "V7StatusFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/t1/d$q;->onLongClick(Landroid/view/View;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/t1/d$q;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/d$q;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/d$q$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v0, 0x1

    .line 1
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->l0:Z

    .line 2
    new-instance v0, Lcom/e39/ak/e39ibus/app/b3;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/b3;-><init>()V

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/d$q$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$q;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/t1/d$q;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v1

    const-wide v2, 0x2d5edfa438230125L    # 3.7890346434837528E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/app/DialogFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.class Lcom/e39/ak/e39ibus/app/t1/d$o$a$a;
.super Ljava/lang/Object;
.source "V7StatusFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/t1/d$o$a;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/t1/d$o$a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/d$o$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/d$o$a$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$o$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/d$o$a$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$o$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/d$o$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$o;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/d$o;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/d;->s0:Landroid/widget/TableLayout;

    invoke-virtual {v0}, Landroid/widget/TableLayout;->removeAllViews()V

    .line 2
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/d$o$a$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$o$a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/t1/d$o$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$o;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/t1/d$o;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-wide v1, 0x2d5edf1838230125L    # 3.78877246960789E-90

    .line 3
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/t1/d$o$a$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$o$a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/t1/d$o$a;->b:Lcom/e39/ak/e39ibus/app/t1/d$o;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/t1/d$o;->b:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/t1/d;->s0:Landroid/widget/TableLayout;

    invoke-virtual {v1, v0}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    return-void
.end method

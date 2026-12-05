.class Lcom/e39/ak/e39ibus/app/r1/d$b;
.super Ljava/lang/Object;
.source "LightsInfoFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/r1/d;->X1([I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Z

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Z

.field final synthetic e:Ljava/lang/String;

.field final synthetic f:Lcom/e39/ak/e39ibus/app/r1/d;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/r1/d;ZLjava/lang/String;ZLjava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/d$b;->f:Lcom/e39/ak/e39ibus/app/r1/d;

    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/r1/d$b;->b:Z

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/r1/d$b;->c:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/e39/ak/e39ibus/app/r1/d$b;->d:Z

    iput-object p5, p0, Lcom/e39/ak/e39ibus/app/r1/d$b;->e:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/r1/d$b;->b:Z

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/d$b;->f:Lcom/e39/ak/e39ibus/app/r1/d;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/d;->i0:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/d$b;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/d$b;->f:Lcom/e39/ak/e39ibus/app/r1/d;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/d;->i0:Landroid/widget/TextView;

    const v2, 0x7f120327

    invoke-virtual {v0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4
    :goto_0
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/r1/d$b;->d:Z

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/d$b;->f:Lcom/e39/ak/e39ibus/app/r1/d;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/d;->l0:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/r1/d$b;->e:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/d$b;->f:Lcom/e39/ak/e39ibus/app/r1/d;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/d;->k0:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/d$b;->f:Lcom/e39/ak/e39ibus/app/r1/d;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/d;->j0:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/d$b;->f:Lcom/e39/ak/e39ibus/app/r1/d;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/d;->m0:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1

    .line 9
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/d$b;->f:Lcom/e39/ak/e39ibus/app/r1/d;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/d;->l0:Landroid/widget/TextView;

    const-wide v3, 0x2d5ed29538230125L    # 3.7827743058622584E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 10
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/d$b;->f:Lcom/e39/ak/e39ibus/app/r1/d;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/d;->k0:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 11
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/d$b;->f:Lcom/e39/ak/e39ibus/app/r1/d;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/d;->j0:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 12
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/d$b;->f:Lcom/e39/ak/e39ibus/app/r1/d;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/d;->m0:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_1
    return-void
.end method

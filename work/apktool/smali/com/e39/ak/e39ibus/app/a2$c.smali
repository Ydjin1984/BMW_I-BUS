.class Lcom/e39/ak/e39ibus/app/a2$c;
.super Ljava/lang/Object;
.source "MIDFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/a2;->Y1([I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:[I

.field final synthetic c:Lcom/e39/ak/e39ibus/app/a2;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/a2;[I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/a2$c;->c:Lcom/e39/ak/e39ibus/app/a2;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/a2$c;->b:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/a2$c;->b:[I

    const/4 v1, 0x5

    aget v0, v0, v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {v0, v2, v3}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-eq v0, v2, :cond_3

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/a2$c;->b:[I

    aget v0, v0, v1

    const/4 v4, 0x2

    invoke-static {v0, v3, v4}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v2, :cond_0

    goto :goto_1

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/a2$c;->b:[I

    aget v0, v0, v1

    invoke-static {v0, v2, v2}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-eq v0, v2, :cond_2

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/a2$c;->b:[I

    aget v0, v0, v1

    const/4 v1, 0x3

    invoke-static {v0, v3, v1}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v2, :cond_1

    goto :goto_0

    .line 3
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/a2$c;->c:Lcom/e39/ak/e39ibus/app/a2;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/a2;->y0:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/a2$c;->c:Lcom/e39/ak/e39ibus/app/a2;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/a2;->y0:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->clearAnimation()V

    goto :goto_2

    .line 5
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/a2$c;->c:Lcom/e39/ak/e39ibus/app/a2;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/a2;->y0:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/a2$c;->c:Lcom/e39/ak/e39ibus/app/a2;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/a2;->y0:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->clearAnimation()V

    goto :goto_2

    .line 7
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/a2$c;->c:Lcom/e39/ak/e39ibus/app/a2;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/a2;->y0:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/a2$c;->c:Lcom/e39/ak/e39ibus/app/a2;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/a2;->y0:Landroid/widget/ImageView;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/a2;->z0:Landroid/view/animation/Animation;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    :goto_2
    return-void
.end method

.class Lcom/e39/ak/e39ibus/app/j2/a$a2$a;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a$a2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:I

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/e39/ak/e39ibus/app/j2/a$a2;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a$a2;ILjava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$a2$a;->d:Lcom/e39/ak/e39ibus/app/j2/a$a2;

    iput p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$a2$a;->b:I

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/j2/a$a2$a;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$a2$a;->d:Lcom/e39/ak/e39ibus/app/j2/a$a2;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$a2;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$a2$a;->d:Lcom/e39/ak/e39ibus/app/j2/a$a2;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$a2;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f090188

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$a2$a;->d:Lcom/e39/ak/e39ibus/app/j2/a$a2;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/j2/a$a2;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->a0()Landroid/view/View;

    move-result-object v1

    const v2, 0x7f090187

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 4
    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-wide v3, 0x2d5e1b6738230125L    # 3.694957293471484E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 5
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$a2$a;->d:Lcom/e39/ak/e39ibus/app/j2/a$a2;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$a2;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f060022

    invoke-static {v2, v3}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v2

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v2, v3}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    :cond_0
    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    const/4 v2, 0x0

    .line 6
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 7
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 8
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$a2$a;->d:Lcom/e39/ak/e39ibus/app/j2/a$a2;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$a2;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget v3, p0, Lcom/e39/ak/e39ibus/app/j2/a$a2$a;->b:I

    invoke-virtual {v2, v0, v3}, Lcom/e39/ak/e39ibus/app/j2/a;->G2(Landroid/widget/TextView;I)V

    .line 9
    invoke-virtual {v1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    .line 10
    iget v3, p0, Lcom/e39/ak/e39ibus/app/j2/a$a2$a;->b:I

    int-to-float v3, v3

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/j2/a;->s2(F)F

    move-result v3

    float-to-int v3, v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 11
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 12
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$a2$a;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 13
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

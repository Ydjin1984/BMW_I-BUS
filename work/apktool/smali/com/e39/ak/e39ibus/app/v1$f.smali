.class Lcom/e39/ak/e39ibus/app/v1$f;
.super Ljava/lang/Object;
.source "LightControl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/v1;->n2()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/v1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/v1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$f;->b:Lcom/e39/ak/e39ibus/app/v1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$f;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->u1:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0600e2

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$f;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1;->v1:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$f;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->u1:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->removeAllViews()V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$f;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->v1:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->removeAllViews()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 5
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

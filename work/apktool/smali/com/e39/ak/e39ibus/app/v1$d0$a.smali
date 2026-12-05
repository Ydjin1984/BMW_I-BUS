.class Lcom/e39/ak/e39ibus/app/v1$d0$a;
.super Ljava/lang/Object;
.source "LightControl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/v1$d0;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/v1$d0;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/v1$d0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$d0$a;->b:Lcom/e39/ak/e39ibus/app/v1$d0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$d0$a;->b:Lcom/e39/ak/e39ibus/app/v1$d0;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1$d0;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/v1;->T0:Landroid/widget/ListView;

    iget v0, v0, Lcom/e39/ak/e39ibus/app/v1$d0;->b:I

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$d0$a;->b:Lcom/e39/ak/e39ibus/app/v1$d0;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/v1$d0;->c:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/v1;->T0:Landroid/widget/ListView;

    iget v0, v0, Lcom/e39/ak/e39ibus/app/v1$d0;->b:I

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v1$d0$a;->b:Lcom/e39/ak/e39ibus/app/v1$d0;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/v1$d0;->c:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060033

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 3
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

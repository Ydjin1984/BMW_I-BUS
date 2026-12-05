.class Lcom/e39/ak/e39ibus/app/j2/a$w$b;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a$w;->onFinish()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/a$w;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a$w;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$w$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$w;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$w$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$w;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$w;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->r4:Z

    .line 2
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->H2:Landroid/widget/TextView;

    if-eqz v1, :cond_0

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/a;->I2:Landroid/widget/TextView;

    if-eqz v2, :cond_0

    .line 3
    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0600e4

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$w$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$w;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$w;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->I2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 5
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

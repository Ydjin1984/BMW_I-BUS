.class Lcom/e39/ak/e39ibus/app/v1$p;
.super Ljava/lang/Object;
.source "LightControl.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/v1;->h2()V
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$p;->b:Lcom/e39/ak/e39ibus/app/v1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/v1;->f0:Z

    if-nez p1, :cond_0

    .line 2
    new-instance p1, Lcom/e39/ak/e39ibus/app/v1$d0;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$p;->b:Lcom/e39/ak/e39ibus/app/v1;

    invoke-direct {p1, v0}, Lcom/e39/ak/e39ibus/app/v1$d0;-><init>(Lcom/e39/ak/e39ibus/app/v1;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$p;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/v1;->L0:Landroid/widget/Button;

    const v1, 0x7f1203ed

    invoke-virtual {p1, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 4
    sput-boolean p1, Lcom/e39/ak/e39ibus/app/v1;->f0:Z

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$p;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/v1;->L0:Landroid/widget/Button;

    const v1, 0x7f12036f

    invoke-virtual {p1, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

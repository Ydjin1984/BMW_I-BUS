.class Lcom/e39/ak/e39ibus/app/j2/a$c1;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a;->O2(Landroid/widget/TextView;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/widget/TextView;

.field final synthetic c:I

.field final synthetic d:Lcom/e39/ak/e39ibus/app/j2/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a;Landroid/widget/TextView;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$c1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$c1;->b:Landroid/widget/TextView;

    iput p3, p0, Lcom/e39/ak/e39ibus/app/j2/a$c1;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$c1;->b:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$c1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$c1;->c:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_0
    return-void
.end method

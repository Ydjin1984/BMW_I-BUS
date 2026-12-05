.class Lcom/e39/ak/e39ibus/app/j2/b$m;
.super Ljava/lang/Object;
.source "Control.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/b;->U1([I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Z

.field final synthetic c:Lcom/e39/ak/e39ibus/app/j2/b;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/b;Z)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/b$m;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iput-boolean p2, p0, Lcom/e39/ak/e39ibus/app/j2/b$m;->b:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$m;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/e39/ak/e39ibus/app/j2/b;->n1:Z

    .line 2
    iget-boolean v2, p0, Lcom/e39/ak/e39ibus/app/j2/b$m;->b:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    .line 3
    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->b1:Landroid/widget/CompoundButton;

    invoke-virtual {v0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v0

    if-nez v0, :cond_1

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$m;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->b1:Landroid/widget/CompoundButton;

    invoke-virtual {v0, v3}, Landroid/widget/CompoundButton;->setChecked(Z)V

    goto :goto_0

    .line 5
    :cond_0
    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->b1:Landroid/widget/CompoundButton;

    invoke-virtual {v0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$m;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/b;->b1:Landroid/widget/CompoundButton;

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 7
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$m;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iput-boolean v3, v0, Lcom/e39/ak/e39ibus/app/j2/b;->n1:Z

    return-void
.end method

.class Lcom/e39/ak/e39ibus/app/c1$t0;
.super Ljava/lang/Object;
.source "CodingFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/c1;->g2()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/c1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/c1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$t0;->b:Lcom/e39/ak/e39ibus/app/c1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1$t0;->b:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->j1:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1$t0;->b:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->j1:Landroid/widget/Button;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1$t0;->b:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->z1:Landroid/widget/TableRow;

    invoke-virtual {v0, v1}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1$t0;->b:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->A1:Landroid/widget/TableRow;

    invoke-virtual {v0, v1}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1$t0;->b:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->B1:Landroid/widget/TableRow;

    invoke-virtual {v0, v1}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1$t0;->b:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->C1:Landroid/widget/TableRow;

    invoke-virtual {v0, v1}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1$t0;->b:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->D1:Landroid/widget/TableRow;

    invoke-virtual {v0, v1}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1$t0;->b:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->H1:Landroid/widget/TableRow;

    invoke-virtual {v0, v1}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1$t0;->b:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->K1:Landroid/widget/TableRow;

    invoke-virtual {v0, v1}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 10
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1$t0;->b:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v2, v2, Lcom/e39/ak/e39ibus/app/b1/c;->f:I

    const/16 v3, 0x26

    if-le v2, v3, :cond_0

    .line 11
    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->E1:Landroid/widget/TableRow;

    invoke-virtual {v0, v1}, Landroid/widget/TableRow;->setVisibility(I)V

    .line 12
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1$t0;->b:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v2, v2, Lcom/e39/ak/e39ibus/app/b1/c;->f:I

    const/16 v3, 0x31

    if-lt v2, v3, :cond_1

    .line 13
    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->F1:Landroid/widget/TableRow;

    invoke-virtual {v0, v1}, Landroid/widget/TableRow;->setVisibility(I)V

    :cond_1
    return-void
.end method

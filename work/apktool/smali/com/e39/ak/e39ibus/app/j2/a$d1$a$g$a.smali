.class Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g$a;
.super Landroid/os/CountDownTimer;
.source "Bordcomputer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;JJ)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g$a;->a:Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g$a;->a:Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g$a;->a:Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->I3:Landroid/widget/ProgressBar;

    iget v2, v0, Lcom/e39/ak/e39ibus/app/j2/a;->B4:I

    invoke-virtual {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g$a;->a:Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->J3:Landroid/widget/ProgressBar;

    iget v2, v0, Lcom/e39/ak/e39ibus/app/j2/a;->B4:I

    invoke-virtual {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    :cond_0
    return-void
.end method

.method public onTick(J)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g$a;->a:Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->Q0:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g$a;->a:Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->I3:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_0

    .line 3
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g$a;->a:Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->I3:Landroid/widget/ProgressBar;

    iget v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->B4:I

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setMax(I)V

    goto :goto_0

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g$a;->a:Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->J3:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_1

    .line 6
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g$a;->a:Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->J3:Landroid/widget/ProgressBar;

    iget v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->B4:I

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 8
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g$a;->a:Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->I3:Landroid/widget/ProgressBar;

    iget v2, v0, Lcom/e39/ak/e39ibus/app/j2/a;->B4:I

    int-to-long v2, v2

    sub-long/2addr v2, p1

    long-to-int v3, v2

    invoke-virtual {v0, v1, v3}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    .line 9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g$a;->a:Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->J3:Landroid/widget/ProgressBar;

    iget v2, v0, Lcom/e39/ak/e39ibus/app/j2/a;->B4:I

    int-to-long v2, v2

    sub-long/2addr v2, p1

    long-to-int p1, v2

    invoke-virtual {v0, v1, p1}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    :cond_2
    return-void
.end method

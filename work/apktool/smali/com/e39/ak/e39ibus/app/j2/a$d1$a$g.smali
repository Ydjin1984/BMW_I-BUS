.class Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a$d1$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->Q0:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->I3:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->I3:Landroid/widget/ProgressBar;

    iget v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->B4:I

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setMax(I)V

    goto :goto_0

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->J3:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_1

    .line 5
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->J3:Landroid/widget/ProgressBar;

    iget v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->B4:I

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 7
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->I3:Landroid/widget/ProgressBar;

    iget v2, v0, Lcom/e39/ak/e39ibus/app/j2/a;->A4:I

    invoke-virtual {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->J3:Landroid/widget/ProgressBar;

    iget v2, v0, Lcom/e39/ak/e39ibus/app/j2/a;->A4:I

    invoke-virtual {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    .line 9
    sget-object v0, Lcom/e39/ak/e39ibus/app/j2/a;->M1:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_2

    .line 10
    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    .line 11
    :cond_2
    new-instance v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g$a;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;->b:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget v2, v1, Lcom/e39/ak/e39ibus/app/j2/a;->B4:I

    iget v1, v1, Lcom/e39/ak/e39ibus/app/j2/a;->A4:I

    sub-int/2addr v2, v1

    int-to-long v3, v2

    const-wide/16 v5, 0x64

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g$a;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$d1$a$g;JJ)V

    .line 12
    invoke-virtual {v0}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/j2/a;->M1:Landroid/os/CountDownTimer;

    const-wide v0, 0x2d5e0ca438230125L    # 3.6878804714937313E-90

    .line 13
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e0ca238230125L    # 3.6878767261526475E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

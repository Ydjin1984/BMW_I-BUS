.class Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;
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
.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a$d1$a;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 1
    :try_start_0
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->I1:Z

    if-nez v0, :cond_7

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f120100

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/o1;->O:Ljava/lang/String;

    .line 3
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->X:Ljava/lang/String;

    const-wide v1, 0x2d5e0cf438230125L    # 3.6880302851370814E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const v1, 0x7f0600d0

    const v2, 0x7f060022

    const v3, 0x7f0600e4

    if-eqz v0, :cond_3

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->D3:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_0

    .line 5
    sget v4, Lcom/e39/ak/e39ibus/app/j2/a;->G0:I

    mul-int/lit8 v4, v4, 0x64

    sget v5, Lcom/e39/ak/e39ibus/app/j2/a;->E0:I

    div-int/2addr v4, v5

    invoke-virtual {v0, v4}, Landroid/widget/ProgressBar;->setSecondaryProgress(I)V

    .line 6
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->b:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sget v4, Lcom/e39/ak/e39ibus/app/j2/a;->G0:I

    if-le v0, v4, :cond_1

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/a;->I2:Landroid/widget/TextView;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->i2:Landroid/view/animation/Animation;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setAnimation(Landroid/view/animation/Animation;)V

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/a;->H2:Landroid/widget/TextView;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->i2:Landroid/view/animation/Animation;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setAnimation(Landroid/view/animation/Animation;)V

    .line 9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/a;->H2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 10
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/a;->I2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 11
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/j2/a;->X2()V

    goto/16 :goto_2

    .line 12
    :cond_1
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-wide v4, 0x2d5e0cf338230125L    # 3.6880284124665395E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 13
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->H2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 14
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->I2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 15
    :cond_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->H2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 16
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->I2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 17
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->I2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->clearAnimation()V

    .line 18
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->H2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->clearAnimation()V

    goto/16 :goto_2

    .line 19
    :cond_3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->D3:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_4

    .line 20
    sget v4, Lcom/e39/ak/e39ibus/app/j2/a;->G0:I

    add-int/lit16 v4, v4, 0x3e8

    mul-int/lit8 v4, v4, 0x64

    sget v5, Lcom/e39/ak/e39ibus/app/j2/a;->E0:I

    div-int/2addr v4, v5

    invoke-virtual {v0, v4}, Landroid/widget/ProgressBar;->setSecondaryProgress(I)V

    .line 21
    :cond_4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->b:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sget v4, Lcom/e39/ak/e39ibus/app/j2/a;->G0:I

    add-int/lit16 v4, v4, 0x3e8

    if-le v0, v4, :cond_5

    .line 22
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/a;->I2:Landroid/widget/TextView;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->i2:Landroid/view/animation/Animation;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setAnimation(Landroid/view/animation/Animation;)V

    .line 23
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/a;->H2:Landroid/widget/TextView;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->i2:Landroid/view/animation/Animation;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setAnimation(Landroid/view/animation/Animation;)V

    .line 24
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/a;->H2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 25
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/a;->I2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 26
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/j2/a;->X2()V

    goto/16 :goto_2

    .line 27
    :cond_5
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-wide v4, 0x2d5e0ce938230125L    # 3.6880096857611208E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 28
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->H2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 29
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->I2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 30
    :cond_6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->H2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 31
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->I2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 32
    :goto_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->I2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->clearAnimation()V

    .line 33
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->H2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->clearAnimation()V

    goto :goto_2

    .line 34
    :cond_7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$d1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$d1;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->D3:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    .line 35
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setSecondaryProgress(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 36
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_8
    :goto_2
    return-void
.end method

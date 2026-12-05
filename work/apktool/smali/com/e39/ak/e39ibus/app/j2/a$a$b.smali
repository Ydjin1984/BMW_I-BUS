.class Lcom/e39/ak/e39ibus/app/j2/a$a$b;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a$a;->onFinish()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/a$a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$a$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$a$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$a;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->B3:Landroid/widget/ProgressBar;

    if-eqz v1, :cond_0

    iget-boolean v2, v0, Lcom/e39/ak/e39ibus/app/j2/a;->q2:Z

    if-nez v2, :cond_0

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->r2:Z

    if-nez v0, :cond_0

    const/16 v0, 0x64

    .line 2
    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$a$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$a;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->y3:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    const v1, 0x7f080214

    .line 4
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 5
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$a$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$a;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    if-eqz v1, :cond_3

    iget-boolean v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->q2:Z

    if-nez v1, :cond_3

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->r2:Z

    if-nez v0, :cond_3

    .line 6
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-wide v1, 0x2d5e046938230125L    # 3.6839347546619967E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$a$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$a;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f060022

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 8
    :cond_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$a$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$a;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0600e4

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 9
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$a$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$a;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f120102

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 10
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$a$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$a;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    const/4 v1, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 11
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$a$b;->b:Lcom/e39/ak/e39ibus/app/j2/a$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$a;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/o1;->O:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    return-void
.end method

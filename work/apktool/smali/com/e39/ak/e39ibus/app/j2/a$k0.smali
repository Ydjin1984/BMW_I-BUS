.class Lcom/e39/ak/e39ibus/app/j2/a$k0;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a;->b2(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 11

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->q2:Z

    const v1, 0x7f060022

    const v2, 0x7f0600e4

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v0, :cond_1

    iget-boolean v6, p1, Lcom/e39/ak/e39ibus/app/j2/a;->r2:Z

    if-nez v6, :cond_1

    .line 2
    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->J2:Landroid/widget/TextView;

    const v6, 0x7f120339

    invoke-virtual {p1, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v0, v6}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    const-wide v6, 0x2d5e092538230125L    # 3.6862044313587514E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v0, v6}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 4
    :try_start_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->C3:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v5}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->C3:Landroid/widget/ProgressBar;

    const/16 v0, 0xaf0

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->C3:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v5}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->B3:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v5}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->B3:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {p1, v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 10
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-wide v6, 0x2d5e091c38230125L    # 3.6861875773238746E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 11
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 12
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 13
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 14
    :goto_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iput-boolean v4, p1, Lcom/e39/ak/e39ibus/app/j2/a;->q2:Z

    .line 15
    iput-boolean v5, p1, Lcom/e39/ak/e39ibus/app/j2/a;->r2:Z

    goto/16 :goto_3

    .line 16
    :cond_1
    iget-boolean v6, p1, Lcom/e39/ak/e39ibus/app/j2/a;->r2:Z

    const/16 v7, 0x8

    const/16 v8, 0x64

    if-nez v6, :cond_4

    if-eqz v0, :cond_4

    .line 17
    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->J2:Landroid/widget/TextView;

    const v6, 0x7f120143

    invoke-virtual {p1, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v0, v6}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 18
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v9, 0x2d5e091a38230125L    # 3.686183831982791E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v9, Lcom/e39/ak/e39ibus/app/j2/a;->x0:Ljava/lang/String;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v0, v6}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 19
    :try_start_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->B3:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v5}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 20
    sget-object p1, Lcom/e39/ak/e39ibus/app/j2/a;->w0:Ljava/lang/String;

    const-wide v9, 0x2d5e091138230125L    # 3.686166977947914E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 21
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->B3:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v8}, Landroid/widget/ProgressBar;->setMax(I)V

    goto :goto_1

    .line 22
    :cond_2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->B3:Landroid/widget/ProgressBar;

    const/16 v0, 0xd4

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 23
    :goto_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->C3:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v7}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 24
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {p1, v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 25
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-wide v6, 0x2d5e091238230125L    # 3.686168850618456E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 26
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2

    .line 27
    :cond_3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 28
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 29
    :goto_2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iput-boolean v4, p1, Lcom/e39/ak/e39ibus/app/j2/a;->r2:Z

    .line 30
    iput-boolean v5, p1, Lcom/e39/ak/e39ibus/app/j2/a;->q2:Z

    goto/16 :goto_3

    .line 31
    :cond_4
    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->J2:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v6

    const v9, 0x7f1200fd

    invoke-virtual {v6, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v0, v6}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 32
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iput-boolean v5, p1, Lcom/e39/ak/e39ibus/app/j2/a;->q2:Z

    .line 33
    iput-boolean v5, p1, Lcom/e39/ak/e39ibus/app/j2/a;->r2:Z

    .line 34
    :try_start_2
    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->B3:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v5}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 35
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->B3:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v8}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 36
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->C3:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v7}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 37
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->I1:Z

    if-nez p1, :cond_6

    .line 38
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120100

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 39
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {p1, v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 40
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-wide v0, 0x2d5e090838230125L    # 3.686150123913037E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 41
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f060068

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_3

    .line 42
    :cond_5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f060023

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_3

    .line 43
    :cond_6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f120102

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 44
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-wide v3, 0x2d5e090738230125L    # 3.686148251242495E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 45
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_3

    .line 46
    :cond_7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_3

    :catch_2
    move-exception p1

    .line 47
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 48
    :goto_3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-wide v0, 0x2d5e09fd38230125L    # 3.686608928195797E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v1, v1, Lcom/e39/ak/e39ibus/app/j2/a;->q2:Z

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 49
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-wide v0, 0x2d5e09f038230125L    # 3.6865845834787525E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$k0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v1, v1, Lcom/e39/ak/e39ibus/app/j2/a;->r2:Z

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

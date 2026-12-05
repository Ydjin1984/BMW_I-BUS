.class Lcom/e39/ak/e39ibus/app/t1/a/a$m0;
.super Ljava/lang/Object;
.source "PreferencesV7.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/t1/a/a;->q2(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:I

.field final synthetic d:Landroid/widget/TextView;

.field final synthetic e:Lcom/e39/ak/e39ibus/app/t1/a/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/a/a;Ljava/lang/String;Ljava/lang/String;ILandroid/widget/TextView;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->e:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->b:Ljava/lang/String;

    iput p4, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->c:I

    iput-object p5, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->d:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 4

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->e:Lcom/e39/ak/e39ibus/app/t1/a/a;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->a:Ljava/lang/String;

    const-string p3, "mph"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->e:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->b:Ljava/lang/String;

    iget v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->c:I

    mul-int v0, v0, p2

    int-to-double v0, v0

    const-wide v2, 0x3fe3e28240b78034L    # 0.6214

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    double-to-int v0, v0

    invoke-interface {p1, p3, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 4
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->e:Lcom/e39/ak/e39ibus/app/t1/a/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/t1/a/a;->l0:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->b:Ljava/lang/String;

    iget v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->c:I

    mul-int v0, v0, p2

    invoke-interface {p1, p3, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 5
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget p3, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->c:I

    mul-int p3, p3, p2

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->a:Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 6
    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->b:Ljava/lang/String;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->e:Lcom/e39/ak/e39ibus/app/t1/a/a;

    const v1, 0x7f120298

    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    if-nez p2, :cond_1

    .line 7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->d:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->e:Lcom/e39/ak/e39ibus/app/t1/a/a;

    const p3, 0x7f120066

    invoke-virtual {p2, p3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_1
    const/16 p1, 0xf

    if-ne p2, p1, :cond_2

    .line 8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->d:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->e:Lcom/e39/ak/e39ibus/app/t1/a/a;

    const p3, 0x7f1200fc

    invoke-virtual {p2, p3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 9
    :cond_2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->d:Landroid/widget/TextView;

    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->e:Lcom/e39/ak/e39ibus/app/t1/a/a;

    const v0, 0x7f120433

    invoke-virtual {p3, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p3

    iget v0, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->c:I

    mul-int p2, p2, v0

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    const-string v0, "xx"

    invoke-virtual {p3, v0, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 10
    :cond_3
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/t1/a/a$m0;->d:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    :goto_1
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.class Lcom/e39/ak/e39ibus/app/f1/b/a$q;
.super Ljava/lang/Object;
.source "Equalizer.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/f1/b/a;->a2(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/f1/b/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/f1/b/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$q;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    .line 1
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Seekbar progress 200kHz "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    mul-int/lit8 v0, p2, 0x5

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->d0:Z

    if-eqz p1, :cond_0

    .line 3
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/f1/a;->g(I)[I

    move-result-object p1

    const/4 p3, 0x0

    invoke-static {p1, p3}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$q;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->v0:Landroid/widget/TextView;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$q;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p3, "200Hz"

    invoke-interface {p1, p3, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$q;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->y0:Landroid/widget/TextView;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$q;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->v0:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$q;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->v0:Landroid/widget/TextView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

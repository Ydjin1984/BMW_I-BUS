.class Lcom/e39/ak/e39ibus/app/f1/b/b$b;
.super Ljava/lang/Object;
.source "Raum_Hall.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/f1/b/b;->W1(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/f1/b/b;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/f1/b/b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/b$b;->a:Lcom/e39/ak/e39ibus/app/f1/b/b;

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

    const-string v0, "Seekbar progress echo "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/f1/b/b;->c0:Z

    const/4 p3, 0x0

    if-eqz p1, :cond_0

    .line 3
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/f1/a;->n(I)[I

    move-result-object p1

    invoke-static {p1, p3}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 4
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/b$b;->a:Lcom/e39/ak/e39ibus/app/f1/b/b;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/b;->f0:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "echo"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-nez p2, :cond_1

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/b$b;->a:Lcom/e39/ak/e39ibus/app/f1/b/b;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/b;->d0:Landroid/widget/SeekBar;

    invoke-virtual {p1, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    :cond_1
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

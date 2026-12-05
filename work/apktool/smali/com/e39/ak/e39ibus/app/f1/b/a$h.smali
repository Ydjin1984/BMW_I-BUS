.class Lcom/e39/ak/e39ibus/app/f1/b/a$h;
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$h;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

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

    const-string v0, "Seekbar progress volume "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2
    sget p1, Lcom/e39/ak/e39ibus/app/f1/a;->g:I

    .line 3
    sput p2, Lcom/e39/ak/e39ibus/app/f1/a;->g:I

    .line 4
    sget-boolean p3, Lcom/e39/ak/e39ibus/app/f1/b/a;->d0:Z

    if-eqz p3, :cond_0

    .line 5
    new-instance p3, Ljava/lang/Thread;

    new-instance v0, Lcom/e39/ak/e39ibus/app/f1/b/a$h$a;

    invoke-direct {v0, p0, p1}, Lcom/e39/ak/e39ibus/app/f1/b/a$h$a;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/a$h;I)V

    invoke-direct {p3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 6
    invoke-virtual {p3}, Ljava/lang/Thread;->start()V

    .line 7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$h;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->v0:Landroid/widget/TextView;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 8
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$h;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$h;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    const v0, 0x7f1201c8

    invoke-virtual {p3, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p3

    sget v0, Lcom/e39/ak/e39ibus/app/f1/a;->g:I

    invoke-interface {p1, p3, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$h;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iput p2, p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->F0:I

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$h;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->v0:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$h;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->v0:Landroid/widget/TextView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

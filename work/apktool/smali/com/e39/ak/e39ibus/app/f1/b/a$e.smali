.class Lcom/e39/ak/e39ibus/app/f1/b/a$e;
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$e;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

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
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$e;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->E0:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/g3/a;->b()I

    .line 3
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->d0:Z

    if-eqz p1, :cond_0

    .line 4
    new-instance p1, Ljava/lang/Thread;

    new-instance p3, Lcom/e39/ak/e39ibus/app/f1/b/a$e$a;

    invoke-direct {p3, p0, p2}, Lcom/e39/ak/e39ibus/app/f1/b/a$e$a;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/a$e;I)V

    invoke-direct {p1, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 5
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$e;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->v0:Landroid/widget/TextView;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$e;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->w0:Landroid/widget/TextView;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$e;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iput p2, p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->F0:I

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$e;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->v0:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    const/4 p1, 0x1

    .line 2
    sput-boolean p1, Lcom/e39/ak/e39ibus/app/u1;->e:Z

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$e;->a:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->v0:Landroid/widget/TextView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.class Lcom/e39/ak/e39ibus/app/f1/b/c$e;
.super Ljava/lang/Object;
.source "Tone.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/f1/b/c;->U1(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/f1/b/c;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/f1/b/c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/c$e;->b:Lcom/e39/ak/e39ibus/app/f1/b/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/c$e;->b:Lcom/e39/ak/e39ibus/app/f1/b/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/c;->c0:Landroid/widget/SeekBar;

    const/16 v0, 0xf

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/c$e;->b:Lcom/e39/ak/e39ibus/app/f1/b/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/c;->d0:Landroid/widget/SeekBar;

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/c$e;->b:Lcom/e39/ak/e39ibus/app/f1/b/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/c;->e0:Landroid/widget/SeekBar;

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/c$e;->b:Lcom/e39/ak/e39ibus/app/f1/b/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/c;->f0:Landroid/widget/SeekBar;

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void
.end method

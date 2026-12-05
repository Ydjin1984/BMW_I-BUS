.class Lcom/e39/ak/e39ibus/app/f1/b/a$d;
.super Ljava/lang/Object;
.source "Equalizer.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/f1/b/a;->a2(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/f1/b/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/f1/b/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$d;->b:Lcom/e39/ak/e39ibus/app/f1/b/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$d;->b:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->E0:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/g3/a;->b()I

    move-result p1

    if-nez p1, :cond_0

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$d;->b:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->w0:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 3
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$d;->b:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->w0:Landroid/widget/TextView;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/f1/b/a;->E0:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/g3/a;->b()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4
    :goto_0
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/e39/ak/e39ibus/app/f1/b/a$d$a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/f1/b/a$d$a;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/a$d;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 5
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

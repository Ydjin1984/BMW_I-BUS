.class Lcom/e39/ak/e39ibus/app/j2/a$s0$a;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a$s0;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:I

.field final synthetic c:Lcom/e39/ak/e39ibus/app/j2/a$s0;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a$s0;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$s0$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$s0;

    iput p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$s0$a;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$s0$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$s0;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->n3:Landroid/widget/TextView;

    if-eqz v1, :cond_1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/a;->o3:Landroid/widget/TextView;

    if-eqz v2, :cond_1

    .line 2
    iget-boolean v2, v0, Lcom/e39/ak/e39ibus/app/j2/a;->a2:Z

    if-eqz v2, :cond_0

    .line 3
    sget v0, Lcom/e39/ak/e39ibus/app/o1;->e0:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$s0$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$s0;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->F3:Landroid/widget/ProgressBar;

    sget v2, Lcom/e39/ak/e39ibus/app/o1;->e0:I

    invoke-virtual {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    goto :goto_0

    .line 5
    :cond_0
    iget v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$s0$a;->b:I

    const/16 v2, -0x64

    if-lt v1, v2, :cond_1

    .line 6
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/j2/a;->F3:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2, v1}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$s0$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$s0;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->n3:Landroid/widget/TextView;

    iget v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$s0$a;->b:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$s0$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$s0;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$s0;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/j2/a;->J2()V

    :cond_1
    :goto_0
    return-void
.end method

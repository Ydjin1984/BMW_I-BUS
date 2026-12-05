.class Lcom/e39/ak/e39ibus/app/j2/a$o0;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a;->a2()V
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$o0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->U0:Z

    if-eqz p1, :cond_0

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$o0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->r3:Landroid/widget/TextView;

    const v1, 0x7f1202f0

    invoke-virtual {p1, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 3
    sput-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->U0:Z

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$o0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->q3:Landroid/widget/TextView;

    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->K:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/e39/ak/e39ibus/app/j2/a;->I2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_0

    .line 5
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$o0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->r3:Landroid/widget/TextView;

    const v1, 0x7f12042e

    invoke-virtual {p1, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    .line 6
    sput-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->U0:Z

    .line 7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$o0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->q3:Landroid/widget/TextView;

    sget v1, Lcom/e39/ak/e39ibus/app/o1;->h1:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/e39/ak/e39ibus/app/j2/a;->I2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

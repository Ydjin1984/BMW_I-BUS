.class Lcom/e39/ak/e39ibus/app/r1/c$s$a;
.super Ljava/lang/Object;
.source "FaultMemory.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/r1/c$s;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/r1/c$s;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/r1/c$s;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$s$a;->b:Lcom/e39/ak/e39ibus/app/r1/c$s;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/c$s$a;->b:Lcom/e39/ak/e39ibus/app/r1/c$s;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/c;->p0:Ljava/lang/String;

    const v2, 0x7f12000a

    invoke-virtual {v0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/c$s$a;->b:Lcom/e39/ak/e39ibus/app/r1/c$s;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c;->y0:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_1

    .line 2
    new-instance v0, Landroid/widget/TableRow;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/c$s$a;->b:Lcom/e39/ak/e39ibus/app/r1/c$s;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 3
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/r1/c$s$a;->b:Lcom/e39/ak/e39ibus/app/r1/c$s;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 4
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/r1/c$s$a;->b:Lcom/e39/ak/e39ibus/app/r1/c$s;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/r1/c;->D0:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5
    invoke-virtual {v0, v2}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 6
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/c$s$a;->b:Lcom/e39/ak/e39ibus/app/r1/c$s;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/c$s;->b:Landroid/widget/TableLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/TableLayout;->addView(Landroid/view/View;I)V

    .line 7
    new-instance v0, Landroid/widget/TableRow;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/c$s$a;->b:Lcom/e39/ak/e39ibus/app/r1/c$s;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 8
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/r1/c$s$a;->b:Lcom/e39/ak/e39ibus/app/r1/c$s;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 9
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/r1/c$s$a;->b:Lcom/e39/ak/e39ibus/app/r1/c$s;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/r1/c;->D0:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 10
    invoke-virtual {v0, v2}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 11
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/c$s$a;->b:Lcom/e39/ak/e39ibus/app/r1/c$s;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/c$s;->b:Landroid/widget/TableLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/TableLayout;->addView(Landroid/view/View;I)V

    .line 12
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/c$s$a;->b:Lcom/e39/ak/e39ibus/app/r1/c$s;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c;->y0:Landroid/widget/ScrollView;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableLayout;

    .line 13
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/c$s$a;->b:Lcom/e39/ak/e39ibus/app/r1/c$s;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/c$s;->b:Landroid/widget/TableLayout;

    invoke-virtual {v2}, Landroid/widget/TableLayout;->getChildCount()I

    move-result v2

    new-array v3, v2, [Landroid/widget/TableRow;

    const/4 v4, 0x0

    .line 14
    :goto_0
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/r1/c$s$a;->b:Lcom/e39/ak/e39ibus/app/r1/c$s;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/r1/c$s;->b:Landroid/widget/TableLayout;

    invoke-virtual {v5}, Landroid/widget/TableLayout;->getChildCount()I

    move-result v5

    if-ge v4, v5, :cond_0

    .line 15
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/r1/c$s$a;->b:Lcom/e39/ak/e39ibus/app/r1/c$s;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/r1/c$s;->b:Landroid/widget/TableLayout;

    invoke-virtual {v5, v4}, Landroid/widget/TableLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TableRow;

    aput-object v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 16
    :cond_0
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/r1/c$s$a;->b:Lcom/e39/ak/e39ibus/app/r1/c$s;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/r1/c$s;->b:Landroid/widget/TableLayout;

    invoke-virtual {v4}, Landroid/widget/TableLayout;->removeAllViews()V

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v2, :cond_2

    .line 17
    aget-object v5, v3, v4

    invoke-virtual {v0, v5}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 18
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/c$s$a;->b:Lcom/e39/ak/e39ibus/app/r1/c$s;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c;->y0:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->removeAllViews()V

    .line 19
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/c$s$a;->b:Lcom/e39/ak/e39ibus/app/r1/c$s;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/c;->y0:Landroid/widget/ScrollView;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c$s;->b:Landroid/widget/TableLayout;

    invoke-virtual {v2, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 20
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/c$s$a;->b:Lcom/e39/ak/e39ibus/app/r1/c$s;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/r1/c;->B0:Lcom/e39/ak/e39ibus/app/e1;

    const v3, 0x7f120392

    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    .line 21
    :cond_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/c$s$a;->b:Lcom/e39/ak/e39ibus/app/r1/c$s;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c;->t0:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 22
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/c$s$a;->b:Lcom/e39/ak/e39ibus/app/r1/c$s;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c;->w0:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-virtual {v0, v1}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setVisibility(I)V

    return-void
.end method

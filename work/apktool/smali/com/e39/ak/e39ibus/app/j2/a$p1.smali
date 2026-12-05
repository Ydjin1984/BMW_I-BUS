.class Lcom/e39/ak/e39ibus/app/j2/a$p1;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a;->k2(B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Ljava/lang/String;

.field final synthetic c:B

.field final synthetic d:Lcom/e39/ak/e39ibus/app/j2/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a;Ljava/lang/String;B)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1;->b:Ljava/lang/String;

    iput-byte p3, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1;->c:B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 1
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v1, 0x2d5e1b7338230125L    # 3.6949797655179865E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    const v2, 0x7f120318

    invoke-virtual {v1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 4
    new-instance v0, Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 5
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 6
    new-instance v1, Lcom/e39/ak/e39ibus/app/z0/a;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/e39/ak/e39ibus/app/z0/a;-><init>(Landroid/content/Context;)V

    .line 7
    iget-byte v3, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1;->c:B

    invoke-virtual {v1, v3}, Lcom/e39/ak/e39ibus/app/z0/a;->b(I)Lcom/github/mikephil/charting/charts/BarChart;

    move-result-object v3

    .line 8
    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v4, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 9
    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 10
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/z0/a;->g:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 11
    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/z0/a;->h:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 12
    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 13
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const v3, 0x1080049

    const/16 v4, 0x15

    if-lt v2, v4, :cond_0

    .line 14
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 15
    :cond_0
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :goto_0
    const/16 v2, 0x32

    const/4 v3, 0x0

    .line 16
    invoke-virtual {v1, v3, v3, v2, v3}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 17
    new-instance v2, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;

    invoke-direct {v2, p0, p1}, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$p1;Landroid/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 18
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xa

    .line 19
    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 20
    invoke-virtual {v2, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 21
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 22
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 23
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 24
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

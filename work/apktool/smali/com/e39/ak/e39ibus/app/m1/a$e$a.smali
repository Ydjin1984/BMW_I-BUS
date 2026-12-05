.class Lcom/e39/ak/e39ibus/app/m1/a$e$a;
.super Ljava/lang/Object;
.source "ExpertFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/m1/a$e;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/widget/ArrayAdapter;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/m1/a$e;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/m1/a$e;Landroid/widget/ArrayAdapter;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/m1/a$e$a;->c:Lcom/e39/ak/e39ibus/app/m1/a$e;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/m1/a$e$a;->b:Landroid/widget/ArrayAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    const/4 p1, 0x0

    .line 1
    :try_start_0
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/m1/a$e$a;->b:Landroid/widget/ArrayAdapter;

    invoke-virtual {p2, p3}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    const-wide p3, 0x2d5e95d938230125L    # 3.7536580242771566E-90

    invoke-static {p3, p4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    const-wide p4, 0x2d5e95db38230125L    # 3.7536617696182404E-90

    invoke-static {p4, p5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p3, p4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 2
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p3

    const/4 p4, 0x2

    rem-int/2addr p3, p4

    if-nez p3, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_1

    .line 3
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p3

    div-int/2addr p3, p4

    sub-int/2addr p3, p4

    .line 4
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 5
    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p3

    .line 6
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    const/16 v2, 0x30

    const/4 v3, 0x1

    if-le v0, v3, :cond_0

    .line 7
    invoke-virtual {p3, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-virtual {p5, p4, v0}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 8
    invoke-virtual {p3, v3}, Ljava/lang/String;->charAt(I)C

    move-result p3

    invoke-virtual {p5, v1, p3}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto :goto_0

    .line 9
    :cond_0
    invoke-virtual {p5, p4, v2}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 10
    invoke-virtual {p3, p1}, Ljava/lang/String;->charAt(I)C

    move-result p3

    invoke-virtual {p5, v1, p3}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 11
    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p3

    sub-int/2addr p3, p4

    invoke-virtual {p5, p3, v2}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 12
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    sub-int/2addr p2, v3

    invoke-virtual {p5, p2, v2}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 13
    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 14
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/o1;->i(Ljava/lang/String;)[I

    move-result-object p2

    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p2

    invoke-static {p2, p1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 15
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/m1/a$e$a;->c:Lcom/e39/ak/e39ibus/app/m1/a$e;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/m1/a$e;->b:Lcom/e39/ak/e39ibus/app/m1/a;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object p2

    const-wide p3, 0x2d5e95da38230125L    # 3.7536598969476985E-90

    invoke-static {p3, p4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 16
    :cond_1
    new-instance p2, Ljava/lang/NumberFormatException;

    invoke-direct {p2}, Ljava/lang/NumberFormatException;-><init>()V

    throw p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p2

    .line 17
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    .line 18
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/m1/a$e$a;->c:Lcom/e39/ak/e39ibus/app/m1/a$e;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/m1/a$e;->b:Lcom/e39/ak/e39ibus/app/m1/a;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object p2

    const-wide p3, 0x2d5e95c638230125L    # 3.753622443536861E-90

    invoke-static {p3, p4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_1
    return-void
.end method

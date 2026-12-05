.class Lcom/e39/ak/e39ibus/app/m1/a$e$c;
.super Ljava/lang/Object;
.source "ExpertFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/m1/a$e;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/widget/EditText;

.field final synthetic c:Landroid/content/SharedPreferences;

.field final synthetic d:Lcom/e39/ak/e39ibus/app/m1/a$e;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/m1/a$e;Landroid/widget/EditText;Landroid/content/SharedPreferences;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/m1/a$e$c;->d:Lcom/e39/ak/e39ibus/app/m1/a$e;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/m1/a$e$c;->b:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/m1/a$e$c;->c:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 8

    const/4 p1, 0x0

    .line 1
    :try_start_0
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/m1/a$e$c;->b:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    const-wide v0, 0x2d5e958d38230125L    # 3.753515701315974E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e958f38230125L    # 3.7535194466570577E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    rem-int/2addr v1, v2

    if-nez v1, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 4
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    div-int/2addr v1, v2

    sub-int/2addr v1, v2

    .line 5
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    .line 7
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x3

    const/16 v6, 0x30

    const/4 v7, 0x1

    if-le v4, v7, :cond_0

    .line 8
    invoke-virtual {v1, p1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v3, v2, v4}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 9
    invoke-virtual {v1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v3, v5, v1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto :goto_0

    .line 10
    :cond_0
    invoke-virtual {v3, v2, v6}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 11
    invoke-virtual {v1, p1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v3, v5, v1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 12
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-virtual {v3, v1, v6}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 13
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v7

    invoke-virtual {v3, v0, v6}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 14
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 15
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->i(Ljava/lang/String;)[I

    move-result-object v0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v0

    invoke-static {v0, p1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 16
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/m1/a$e$c;->d:Lcom/e39/ak/e39ibus/app/m1/a$e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/m1/a$e;->b:Lcom/e39/ak/e39ibus/app/m1/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    const-wide v1, 0x2d5e958e38230125L    # 3.753517573986516E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 17
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/m1/a$e$c;->c:Landroid/content/SharedPreferences;

    const-wide v1, 0x2d5e947a38230125L    # 3.753000716916958E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5e946b38230125L    # 3.7529726268588297E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 18
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 19
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e946a38230125L    # 3.752970754188288E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 20
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/m1/a$e$c;->c:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-wide v1, 0x2d5e946438230125L    # 3.7529595181650366E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_1

    .line 21
    :cond_2
    new-instance p2, Ljava/lang/NumberFormatException;

    invoke-direct {p2}, Ljava/lang/NumberFormatException;-><init>()V

    throw p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p2

    .line 22
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    .line 23
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/m1/a$e$c;->d:Lcom/e39/ak/e39ibus/app/m1/a$e;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/m1/a$e;->b:Lcom/e39/ak/e39ibus/app/m1/a;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object p2

    const-wide v0, 0x2d5e945538230125L    # 3.7529314281069084E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_1
    return-void
.end method

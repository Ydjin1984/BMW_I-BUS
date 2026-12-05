.class Lcom/e39/ak/e39ibus/app/j2/a$v0;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$v0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 5

    .line 1
    :try_start_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$v0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->P2:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$v0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    const-wide v1, 0x2d5e0c5238230125L    # 3.6877269125092973E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    sub-int/2addr p1, v0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$v0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-wide v3, 0x2d5e0c4238230125L    # 3.6876969497806273E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$v0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->P2:Landroid/widget/TextView;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 4
    sget v0, Lcom/e39/ak/e39ibus/app/j2/a;->H0:I

    if-lez v0, :cond_0

    .line 5
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$v0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a;->E3:Landroid/widget/ProgressBar;

    div-int/2addr p1, v0

    invoke-virtual {v1, v2, p1}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V

    .line 6
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$v0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$v0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    const v2, 0x7f12012f

    invoke-virtual {v1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v1, 0x2d5e0c3238230125L    # 3.6876669870519573E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$v0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    const v2, 0x7f12052c

    invoke-virtual {v1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/j2/a;->T2(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 7
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    const/4 p1, 0x1

    return p1
.end method

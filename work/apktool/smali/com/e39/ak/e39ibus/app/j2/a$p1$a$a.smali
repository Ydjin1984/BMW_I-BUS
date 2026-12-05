.class Lcom/e39/ak/e39ibus/app/j2/a$p1$a$a;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/widget/Switch;

.field final synthetic c:Landroid/widget/Spinner;

.field final synthetic d:Lcom/e39/ak/e39ibus/app/j2/a$p1$a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a$p1$a;Landroid/widget/Switch;Landroid/widget/Spinner;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$a;->d:Lcom/e39/ak/e39ibus/app/j2/a$p1$a;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$a;->b:Landroid/widget/Switch;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$a;->c:Landroid/widget/Spinner;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 5

    .line 1
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$a;->b:Landroid/widget/Switch;

    invoke-virtual {p2}, Landroid/widget/Switch;->isChecked()Z

    move-result p2

    const v0, 0x7f120174

    const/4 v1, 0x1

    if-eqz p2, :cond_4

    .line 2
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$a;->c:Landroid/widget/Spinner;

    invoke-virtual {p2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p2

    const/4 v2, 0x3

    if-eqz p2, :cond_3

    if-eq p2, v1, :cond_2

    const/4 v3, 0x2

    if-eq p2, v3, :cond_1

    if-eq p2, v2, :cond_0

    const/4 v2, 0x5

    goto :goto_0

    :cond_0
    const/16 v2, 0xf

    goto :goto_0

    :cond_1
    const/16 v2, 0xa

    goto :goto_0

    :cond_2
    const/4 v2, 0x1

    .line 3
    :cond_3
    :goto_0
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/j2/a;->H1:Z

    .line 4
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$a;->d:Lcom/e39/ak/e39ibus/app/j2/a$p1$a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$a;->d:Lcom/e39/ak/e39ibus/app/j2/a$p1$a;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v3, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$a;->d:Lcom/e39/ak/e39ibus/app/j2/a$p1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-byte v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$p1;->c:B

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 5
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$a;->d:Lcom/e39/ak/e39ibus/app/j2/a$p1$a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v0, p2, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-byte p2, p2, Lcom/e39/ak/e39ibus/app/j2/a$p1;->c:B

    int-to-long v1, v2

    const-wide/16 v3, 0x3e8

    mul-long v1, v1, v3

    const-wide/16 v3, 0x3c

    mul-long v1, v1, v3

    invoke-virtual {v0, p2, v1, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->E2(IJ)V

    goto :goto_1

    :cond_4
    const/4 p2, 0x0

    .line 6
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/j2/a;->H1:Z

    .line 7
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$a;->d:Lcom/e39/ak/e39ibus/app/j2/a$p1$a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$a;->d:Lcom/e39/ak/e39ibus/app/j2/a$p1$a;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v4, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$a;->d:Lcom/e39/ak/e39ibus/app/j2/a$p1$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-byte v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$p1;->c:B

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 8
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$a;->d:Lcom/e39/ak/e39ibus/app/j2/a$p1$a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-byte v0, p2, Lcom/e39/ak/e39ibus/app/j2/a$p1;->c:B

    if-ne v0, v1, :cond_5

    .line 9
    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {p2}, Lcom/e39/ak/e39ibus/app/j2/a;->u2()V

    goto :goto_1

    .line 10
    :cond_5
    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {p2}, Lcom/e39/ak/e39ibus/app/j2/a;->v2()V

    .line 11
    :goto_1
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

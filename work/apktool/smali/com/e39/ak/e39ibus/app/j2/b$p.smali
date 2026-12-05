.class Lcom/e39/ak/e39ibus/app/j2/b$p;
.super Ljava/lang/Object;
.source "Control.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/b;->V1()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/widget/EditText;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/j2/b;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/b;Landroid/widget/EditText;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/b$p;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/b$p;->b:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 1
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/b$p;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$p;->b:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Lcom/e39/ak/e39ibus/app/j2/b;->E1:Ljava/lang/String;

    .line 2
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/b$p;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/b;->E1:Ljava/lang/String;

    const-string v0, ""

    invoke-virtual {p2, v0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p2

    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 3
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/b$p;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    invoke-virtual {p2}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/b$p;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120330

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/Toast;->show()V

    .line 4
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    goto/16 :goto_1

    .line 5
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/b$p;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/b;->f1:Landroid/widget/CompoundButton;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 6
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->D0:Z

    if-eqz p1, :cond_1

    .line 7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/b$p;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/b;->Q0:Lcom/e39/ak/e39ibus/app/b2;

    const/16 p2, 0x9

    invoke-virtual {p1, p2, v0}, Lcom/e39/ak/e39ibus/app/b2;->e(IZ)[I

    move-result-object p1

    invoke-static {p1, v0}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/b$p;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/b;->Q0:Lcom/e39/ak/e39ibus/app/b2;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/b2;->f()V

    .line 9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/b$p;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/j2/b;->Q0:Lcom/e39/ak/e39ibus/app/b2;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/b;->E1:Ljava/lang/String;

    invoke-virtual {p2, p1}, Lcom/e39/ak/e39ibus/app/b2;->p(Ljava/lang/String;)V

    .line 10
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/b$p;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/b;->Q0:Lcom/e39/ak/e39ibus/app/b2;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/b2;->f()V

    goto :goto_0

    .line 11
    :cond_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/b$p;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/b;->E1:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/o1;->n1(I)[I

    move-result-object p1

    invoke-static {p1, p2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 12
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/b$p;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/b;->E1:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p2, Lcom/e39/ak/e39ibus/app/j2/a;->q0:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 13
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/b$p;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/b;->g1:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 14
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/b$p;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/j2/b;->E1:Ljava/lang/String;

    const-string v0, "SpeedLimit"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 15
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/b$p;->c:Lcom/e39/ak/e39ibus/app/j2/b;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/b;->E1:Ljava/lang/String;

    sput-object p1, Lcom/e39/ak/e39ibus/app/o1;->P:Ljava/lang/String;

    :goto_1
    return-void
.end method

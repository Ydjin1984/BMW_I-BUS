.class Lcom/onegravity/colorpicker/d$a;
.super Ljava/lang/Object;
.source "ExactComponent.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/onegravity/colorpicker/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/onegravity/colorpicker/d;


# direct methods
.method constructor <init>(Lcom/onegravity/colorpicker/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/onegravity/colorpicker/d$a;->b:Lcom/onegravity/colorpicker/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 4

    .line 1
    iget-object p1, p0, Lcom/onegravity/colorpicker/d$a;->b:Lcom/onegravity/colorpicker/d;

    invoke-static {p1}, Lcom/onegravity/colorpicker/d;->a(Lcom/onegravity/colorpicker/d;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 2
    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/onegravity/colorpicker/d$a;->b:Lcom/onegravity/colorpicker/d;

    .line 3
    invoke-static {p1}, Lcom/onegravity/colorpicker/d;->b(Lcom/onegravity/colorpicker/d;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/onegravity/colorpicker/d$a;->b:Lcom/onegravity/colorpicker/d;

    invoke-static {v0}, Lcom/onegravity/colorpicker/d;->c(Lcom/onegravity/colorpicker/d;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/onegravity/colorpicker/d$a;->b:Lcom/onegravity/colorpicker/d;

    .line 4
    invoke-static {v1}, Lcom/onegravity/colorpicker/d;->d(Lcom/onegravity/colorpicker/d;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/onegravity/colorpicker/d$a;->b:Lcom/onegravity/colorpicker/d;

    invoke-static {v2}, Lcom/onegravity/colorpicker/d;->e(Lcom/onegravity/colorpicker/d;)Landroid/widget/EditText;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/onegravity/colorpicker/d$a;->b:Lcom/onegravity/colorpicker/d;

    .line 5
    invoke-static {v3}, Lcom/onegravity/colorpicker/d;->f(Lcom/onegravity/colorpicker/d;)Z

    move-result v3

    .line 6
    invoke-static {p1, v0, v1, v2, v3}, Lcom/onegravity/colorpicker/m;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)I

    move-result p1

    .line 7
    iget-object v0, p0, Lcom/onegravity/colorpicker/d$a;->b:Lcom/onegravity/colorpicker/d;

    invoke-static {v0}, Lcom/onegravity/colorpicker/d;->g(Lcom/onegravity/colorpicker/d;)Lcom/onegravity/colorpicker/ColorWheelView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/onegravity/colorpicker/ColorWheelView;->setNewCenterColor(I)V

    .line 8
    iget-object v0, p0, Lcom/onegravity/colorpicker/d$a;->b:Lcom/onegravity/colorpicker/d;

    invoke-static {v0}, Lcom/onegravity/colorpicker/d;->h(Lcom/onegravity/colorpicker/d;)Lcom/onegravity/colorpicker/e;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 9
    iget-object v0, p0, Lcom/onegravity/colorpicker/d$a;->b:Lcom/onegravity/colorpicker/d;

    invoke-static {v0}, Lcom/onegravity/colorpicker/d;->h(Lcom/onegravity/colorpicker/d;)Lcom/onegravity/colorpicker/e;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/onegravity/colorpicker/e;->b(I)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

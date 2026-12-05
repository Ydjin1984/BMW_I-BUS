.class Lcom/onegravity/colorpicker/a$d;
.super Ljava/lang/Object;
.source "ColorPicker.java"

# interfaces
.implements Landroid/widget/TabHost$TabContentFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/onegravity/colorpicker/a;->m(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/onegravity/colorpicker/a;


# direct methods
.method constructor <init>(Lcom/onegravity/colorpicker/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/onegravity/colorpicker/a$d;->a:Lcom/onegravity/colorpicker/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createTabContent(Ljava/lang/String;)Landroid/view/View;
    .locals 5

    const-string v0, "wheel"

    .line 1
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    iget-object p1, p0, Lcom/onegravity/colorpicker/a$d;->a:Lcom/onegravity/colorpicker/a;

    new-instance v0, Lcom/onegravity/colorpicker/c;

    invoke-static {p1}, Lcom/onegravity/colorpicker/a;->c(Lcom/onegravity/colorpicker/a;)I

    move-result v1

    iget-object v2, p0, Lcom/onegravity/colorpicker/a$d;->a:Lcom/onegravity/colorpicker/a;

    invoke-static {v2}, Lcom/onegravity/colorpicker/a;->e(Lcom/onegravity/colorpicker/a;)I

    move-result v2

    iget-object v3, p0, Lcom/onegravity/colorpicker/a$d;->a:Lcom/onegravity/colorpicker/a;

    invoke-static {v3}, Lcom/onegravity/colorpicker/a;->h(Lcom/onegravity/colorpicker/a;)Z

    move-result v3

    iget-object v4, p0, Lcom/onegravity/colorpicker/a$d;->a:Lcom/onegravity/colorpicker/a;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/onegravity/colorpicker/c;-><init>(IIZLcom/onegravity/colorpicker/e;)V

    invoke-static {p1, v0}, Lcom/onegravity/colorpicker/a;->g(Lcom/onegravity/colorpicker/a;Lcom/onegravity/colorpicker/c;)Lcom/onegravity/colorpicker/c;

    .line 3
    iget-object p1, p0, Lcom/onegravity/colorpicker/a$d;->a:Lcom/onegravity/colorpicker/a;

    invoke-static {p1}, Lcom/onegravity/colorpicker/a;->f(Lcom/onegravity/colorpicker/a;)Lcom/onegravity/colorpicker/c;

    move-result-object p1

    iget-object v0, p0, Lcom/onegravity/colorpicker/a$d;->a:Lcom/onegravity/colorpicker/a;

    invoke-static {v0}, Lcom/onegravity/colorpicker/a;->i(Lcom/onegravity/colorpicker/a;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/c;->b(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_0
    const-string v0, "exact"

    .line 4
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 5
    iget-object p1, p0, Lcom/onegravity/colorpicker/a$d;->a:Lcom/onegravity/colorpicker/a;

    new-instance v0, Lcom/onegravity/colorpicker/d;

    invoke-static {p1}, Lcom/onegravity/colorpicker/a;->c(Lcom/onegravity/colorpicker/a;)I

    move-result v1

    iget-object v2, p0, Lcom/onegravity/colorpicker/a$d;->a:Lcom/onegravity/colorpicker/a;

    invoke-static {v2}, Lcom/onegravity/colorpicker/a;->e(Lcom/onegravity/colorpicker/a;)I

    move-result v2

    iget-object v3, p0, Lcom/onegravity/colorpicker/a$d;->a:Lcom/onegravity/colorpicker/a;

    invoke-static {v3}, Lcom/onegravity/colorpicker/a;->h(Lcom/onegravity/colorpicker/a;)Z

    move-result v3

    iget-object v4, p0, Lcom/onegravity/colorpicker/a$d;->a:Lcom/onegravity/colorpicker/a;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/onegravity/colorpicker/d;-><init>(IIZLcom/onegravity/colorpicker/e;)V

    invoke-static {p1, v0}, Lcom/onegravity/colorpicker/a;->k(Lcom/onegravity/colorpicker/a;Lcom/onegravity/colorpicker/d;)Lcom/onegravity/colorpicker/d;

    .line 6
    iget-object p1, p0, Lcom/onegravity/colorpicker/a$d;->a:Lcom/onegravity/colorpicker/a;

    invoke-static {p1}, Lcom/onegravity/colorpicker/a;->j(Lcom/onegravity/colorpicker/a;)Lcom/onegravity/colorpicker/d;

    move-result-object p1

    iget-object v0, p0, Lcom/onegravity/colorpicker/a$d;->a:Lcom/onegravity/colorpicker/a;

    invoke-static {v0}, Lcom/onegravity/colorpicker/a;->i(Lcom/onegravity/colorpicker/a;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/onegravity/colorpicker/d;->j(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

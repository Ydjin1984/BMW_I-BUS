.class Lcom/e39/ak/e39ibus/app/v0$c;
.super Ljava/lang/Object;
.source "AppSelection.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/v0;->b(Landroid/app/AlertDialog;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:I

.field final synthetic c:Landroid/app/AlertDialog;

.field final synthetic d:Lcom/e39/ak/e39ibus/app/v0;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/v0;ILandroid/app/AlertDialog;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v0$c;->d:Lcom/e39/ak/e39ibus/app/v0;

    iput p2, p0, Lcom/e39/ak/e39ibus/app/v0$c;->b:I

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/v0$c;->c:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v0$c;->d:Lcom/e39/ak/e39ibus/app/v0;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/v0;->a:Landroid/app/Activity;

    .line 2
    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 3
    iget p2, p0, Lcom/e39/ak/e39ibus/app/v0$c;->b:I

    const/4 p4, 0x1

    if-eq p2, p4, :cond_1

    const/4 p4, 0x2

    if-eq p2, p4, :cond_0

    .line 4
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "AppSelection"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p5, p0, Lcom/e39/ak/e39ibus/app/v0$c;->b:I

    sub-int/2addr p5, p4

    invoke-static {p5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object p4, p0, Lcom/e39/ak/e39ibus/app/v0$c;->d:Lcom/e39/ak/e39ibus/app/v0;

    invoke-static {p4}, Lcom/e39/ak/e39ibus/app/v0;->a(Lcom/e39/ak/e39ibus/app/v0;)Ljava/util/List;

    move-result-object p4

    invoke-interface {p4, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/e39/ak/e39ibus/app/s1/c;

    iget-object p3, p3, Lcom/e39/ak/e39ibus/app/s1/c;->a:Ljava/lang/String;

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 5
    :cond_0
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v0$c;->d:Lcom/e39/ak/e39ibus/app/v0;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/v0;->a:Landroid/app/Activity;

    const p4, 0x7f120177

    invoke-virtual {p2, p4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p2

    iget-object p4, p0, Lcom/e39/ak/e39ibus/app/v0$c;->d:Lcom/e39/ak/e39ibus/app/v0;

    invoke-static {p4}, Lcom/e39/ak/e39ibus/app/v0;->a(Lcom/e39/ak/e39ibus/app/v0;)Ljava/util/List;

    move-result-object p4

    invoke-interface {p4, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/e39/ak/e39ibus/app/s1/c;

    iget-object p3, p3, Lcom/e39/ak/e39ibus/app/s1/c;->a:Ljava/lang/String;

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 6
    :cond_1
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v0$c;->d:Lcom/e39/ak/e39ibus/app/v0;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/v0;->a:Landroid/app/Activity;

    const p4, 0x7f120176

    invoke-virtual {p2, p4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p2

    iget-object p4, p0, Lcom/e39/ak/e39ibus/app/v0$c;->d:Lcom/e39/ak/e39ibus/app/v0;

    invoke-static {p4}, Lcom/e39/ak/e39ibus/app/v0;->a(Lcom/e39/ak/e39ibus/app/v0;)Ljava/util/List;

    move-result-object p4

    invoke-interface {p4, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/e39/ak/e39ibus/app/s1/c;

    iget-object p3, p3, Lcom/e39/ak/e39ibus/app/s1/c;->a:Ljava/lang/String;

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 7
    :goto_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v0$c;->c:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

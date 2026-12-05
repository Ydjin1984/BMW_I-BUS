.class Lcom/e39/ak/e39ibus/app/z1$c;
.super Ljava/lang/Object;
.source "MFLPreference.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/z1;->o2(Landroid/app/AlertDialog;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Landroid/app/AlertDialog;

.field final synthetic d:Lcom/e39/ak/e39ibus/app/z1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/z1;Ljava/lang/String;Landroid/app/AlertDialog;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/z1$c;->d:Lcom/e39/ak/e39ibus/app/z1;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/z1$c;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/z1$c;->c:Landroid/app/AlertDialog;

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
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/z1$c;->d:Lcom/e39/ak/e39ibus/app/z1;

    .line 2
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 3
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/z1$c;->b:Ljava/lang/String;

    iget-object p4, p0, Lcom/e39/ak/e39ibus/app/z1$c;->d:Lcom/e39/ak/e39ibus/app/z1;

    invoke-static {p4}, Lcom/e39/ak/e39ibus/app/z1;->n2(Lcom/e39/ak/e39ibus/app/z1;)Ljava/util/List;

    move-result-object p4

    invoke-interface {p4, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/e39/ak/e39ibus/app/s1/c;

    iget-object p3, p3, Lcom/e39/ak/e39ibus/app/s1/c;->a:Ljava/lang/String;

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/z1$c;->c:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

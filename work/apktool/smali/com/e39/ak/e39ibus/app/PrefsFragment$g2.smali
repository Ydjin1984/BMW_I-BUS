.class Lcom/e39/ak/e39ibus/app/PrefsFragment$g2;
.super Ljava/lang/Object;
.source "PrefsFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/PrefsFragment;->p2(Landroid/app/AlertDialog;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:I

.field final synthetic c:Landroid/app/AlertDialog;

.field final synthetic d:Lcom/e39/ak/e39ibus/app/PrefsFragment;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;ILandroid/app/AlertDialog;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$g2;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    iput p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$g2;->b:I

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$g2;->c:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2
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
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$g2;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    .line 2
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroidx/preference/j;->b(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 3
    iget p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$g2;->b:I

    const p4, 0x7f120021

    const/4 p5, 0x1

    if-ne p2, p5, :cond_0

    .line 4
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    iget-object p5, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$g2;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v0, 0x7f120176

    invoke-virtual {p5, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p5

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$g2;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/PrefsFragment;->o2(Lcom/e39/ak/e39ibus/app/PrefsFragment;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/e39/ak/e39ibus/app/s1/c;

    iget-object p3, p3, Lcom/e39/ak/e39ibus/app/s1/c;->a:Ljava/lang/String;

    invoke-interface {p2, p5, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 5
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$g2;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {p2, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p2

    .line 6
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p5, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$g2;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {p5, p4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide p4, 0x2d5e413438230125L    # 3.7130791263052265E-90

    invoke-static {p4, p5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p4, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$g2;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {p4, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p4

    const-wide v0, 0x2d5e413638230125L    # 3.7130828716463103E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p5

    invoke-interface {p1, p4, p5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 7
    :cond_0
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    iget-object p5, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$g2;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v0, 0x7f120177

    invoke-virtual {p5, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p5

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$g2;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/PrefsFragment;->o2(Lcom/e39/ak/e39ibus/app/PrefsFragment;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/e39/ak/e39ibus/app/s1/c;

    iget-object p3, p3, Lcom/e39/ak/e39ibus/app/s1/c;->a:Ljava/lang/String;

    invoke-interface {p2, p5, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 8
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$g2;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {p2, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroidx/preference/g;->h(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p2

    .line 9
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p5, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$g2;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {p5, p4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide p4, 0x2d5e413138230125L    # 3.713073508293601E-90

    invoke-static {p4, p5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p4, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$g2;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {p4, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p4

    const-wide v0, 0x2d5e413338230125L    # 3.7130772536346847E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p5

    invoke-interface {p1, p4, p5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroidx/preference/Preference;->C0(Ljava/lang/CharSequence;)V

    .line 10
    :goto_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$g2;->c:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

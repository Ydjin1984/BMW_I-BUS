.class Lcom/e39/ak/e39ibus/app/m1/a$e;
.super Ljava/lang/Object;
.source "ExpertFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/m1/a;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/m1/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/m1/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/m1/a$e;->b:Lcom/e39/ak/e39ibus/app/m1/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 1
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/m1/a$e;->b:Lcom/e39/ak/e39ibus/app/m1/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/m1/a$e;->b:Lcom/e39/ak/e39ibus/app/m1/a;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/m1/a;->V1(Lcom/e39/ak/e39ibus/app/m1/a;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/m1/a$e;->b:Lcom/e39/ak/e39ibus/app/m1/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-wide v1, 0x2d5e944a38230125L    # 3.7529108287309478E-90

    .line 4
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5e943b38230125L    # 3.7528827386728196E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5e943a38230125L    # 3.7528808660022777E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 5
    new-instance v2, Landroid/widget/ArrayAdapter;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/m1/a$e;->b:Lcom/e39/ak/e39ibus/app/m1/a;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v3

    const v4, 0x7f0c007f

    invoke-direct {v2, v3, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    .line 6
    invoke-virtual {v2, v1}, Landroid/widget/ArrayAdapter;->addAll([Ljava/lang/Object;)V

    .line 7
    new-instance v3, Landroid/widget/ListView;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/m1/a$e;->b:Lcom/e39/ak/e39ibus/app/m1/a;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 8
    invoke-virtual {v3, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const/16 v4, 0x28

    .line 9
    invoke-virtual {v3, v4}, Landroid/widget/ListView;->setMinimumHeight(I)V

    .line 10
    new-instance v4, Lcom/e39/ak/e39ibus/app/m1/a$e$a;

    invoke-direct {v4, p0, v2}, Lcom/e39/ak/e39ibus/app/m1/a$e$a;-><init>(Lcom/e39/ak/e39ibus/app/m1/a$e;Landroid/widget/ArrayAdapter;)V

    invoke-virtual {v3, v4}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 11
    new-instance v4, Lcom/e39/ak/e39ibus/app/m1/a$e$b;

    invoke-direct {v4, p0, v2, v0}, Lcom/e39/ak/e39ibus/app/m1/a$e$b;-><init>(Lcom/e39/ak/e39ibus/app/m1/a$e;Landroid/widget/ArrayAdapter;Landroid/content/SharedPreferences;)V

    invoke-virtual {v3, v4}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 12
    new-instance v2, Landroid/widget/EditText;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/m1/a$e;->b:Lcom/e39/ak/e39ibus/app/m1/a;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-direct {v2, v4}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-wide v4, 0x2d5e943438230125L    # 3.7528696299790265E-90

    .line 13
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 14
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1a

    if-lt v4, v5, :cond_0

    .line 15
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setAutofillHints([Ljava/lang/String;)V

    :cond_0
    const/16 v1, 0x1001

    .line 16
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 17
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/m1/a$e;->b:Lcom/e39/ak/e39ibus/app/m1/a;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-direct {v1, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 18
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 19
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 20
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 21
    new-instance v3, Landroid/widget/ScrollView;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/m1/a$e;->b:Lcom/e39/ak/e39ibus/app/m1/a;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/16 v4, 0xa

    const/4 v5, 0x0

    .line 22
    invoke-virtual {v3, v4, v5, v4, v5}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 23
    invoke-virtual {v3, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 24
    invoke-virtual {p1, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const-wide v3, 0x2d5e942138230125L    # 3.752834049238731E-90

    .line 25
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/e39/ak/e39ibus/app/m1/a$e$c;

    invoke-direct {v3, p0, v2, v0}, Lcom/e39/ak/e39ibus/app/m1/a$e$c;-><init>(Lcom/e39/ak/e39ibus/app/m1/a$e;Landroid/widget/EditText;Landroid/content/SharedPreferences;)V

    invoke-virtual {p1, v1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 26
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/m1/a$e;->b:Lcom/e39/ak/e39ibus/app/m1/a;

    const/high16 v1, 0x1040000

    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/m1/a$e$d;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/m1/a$e$d;-><init>(Lcom/e39/ak/e39ibus/app/m1/a$e;)V

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 27
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

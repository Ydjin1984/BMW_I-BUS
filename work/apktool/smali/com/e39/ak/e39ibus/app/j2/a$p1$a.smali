.class Lcom/e39/ak/e39ibus/app/j2/a$p1$a;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a$p1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/app/AlertDialog;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/j2/a$p1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a$p1;Landroid/app/AlertDialog;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->b:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 11

    .line 1
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/j2/a$p1;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v1, 0x2d5e149738230125L    # 3.6916913560464507E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    const v2, 0x7f120318

    invoke-virtual {v1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v1, 0x2d5e149138230125L    # 3.6916801200231994E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    const v2, 0x7f12048b

    invoke-virtual {v1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 4
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 5
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    const v3, 0x7f12001d

    invoke-virtual {v2, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 6
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0700a7

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 7
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 8
    new-instance v3, Landroid/widget/Switch;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 9
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    const v5, 0x7f12001c

    invoke-virtual {v4, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 10
    new-instance v4, Landroid/widget/Spinner;

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v5}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    .line 11
    sget-object v5, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-wide v6, 0x2d5e149338230125L    # 3.691683865364283E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const v5, 0x7f060068

    .line 12
    invoke-virtual {v4, v5}, Landroid/widget/Spinner;->setPopupBackgroundResource(I)V

    .line 13
    :cond_0
    new-instance v5, Landroid/widget/ArrayAdapter;

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v6}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v6

    const v7, 0x1090011

    invoke-direct {v5, v6, v7}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    const-wide v6, 0x2d5e148938230125L    # 3.6916651386588644E-90

    .line 14
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    const-wide v6, 0x2d5e148738230125L    # 3.6916613933177807E-90

    .line 15
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    const-wide v6, 0x2d5e1b7d38230125L    # 3.6949984922234053E-90

    .line 16
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    const-wide v6, 0x2d5e1b7a38230125L    # 3.6949928742117796E-90

    .line 17
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    .line 18
    invoke-virtual {v4, v5}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 19
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    const v8, 0x7f120174

    invoke-virtual {v7, v8}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-byte v7, v7, Lcom/e39/ak/e39ibus/app/j2/a$p1;->c:B

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    const/16 v6, 0xa

    const/4 v8, 0x1

    if-eqz v5, :cond_5

    const/4 v9, 0x3

    if-eq v5, v9, :cond_4

    const/4 v10, 0x5

    if-eq v5, v10, :cond_3

    if-eq v5, v6, :cond_2

    const/16 v10, 0xf

    if-eq v5, v10, :cond_1

    goto :goto_0

    .line 20
    :cond_1
    invoke-virtual {v4, v9}, Landroid/widget/Spinner;->setSelection(I)V

    .line 21
    invoke-virtual {v3, v8}, Landroid/widget/Switch;->setChecked(Z)V

    goto :goto_0

    :cond_2
    const/4 v5, 0x2

    .line 22
    invoke-virtual {v4, v5}, Landroid/widget/Spinner;->setSelection(I)V

    .line 23
    invoke-virtual {v3, v8}, Landroid/widget/Switch;->setChecked(Z)V

    goto :goto_0

    .line 24
    :cond_3
    invoke-virtual {v4, v8}, Landroid/widget/Spinner;->setSelection(I)V

    .line 25
    invoke-virtual {v3, v8}, Landroid/widget/Switch;->setChecked(Z)V

    goto :goto_0

    .line 26
    :cond_4
    invoke-virtual {v4, v7}, Landroid/widget/Spinner;->setSelection(I)V

    .line 27
    invoke-virtual {v3, v8}, Landroid/widget/Switch;->setChecked(Z)V

    goto :goto_0

    .line 28
    :cond_5
    invoke-virtual {v4, v8}, Landroid/widget/Spinner;->setSelection(I)V

    .line 29
    invoke-virtual {v3, v7}, Landroid/widget/Switch;->setChecked(Z)V

    .line 30
    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 31
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 32
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v9}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v5, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 33
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 34
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 35
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 36
    invoke-virtual {v0, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 37
    invoke-virtual {v0, v6, v7, v6, v7}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 38
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 39
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    const v1, 0x104000a

    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$a;

    invoke-direct {v1, p0, v3, v4}, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$a;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$p1$a;Landroid/widget/Switch;Landroid/widget/Spinner;)V

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 40
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    const/high16 v1, 0x1040000

    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$b;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$b;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$p1$a;)V

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 41
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$p1$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$p1;->d:Lcom/e39/ak/e39ibus/app/j2/a;

    const v1, 0x7f1200dd

    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$c;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/j2/a$p1$a$c;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$p1$a;)V

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 42
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

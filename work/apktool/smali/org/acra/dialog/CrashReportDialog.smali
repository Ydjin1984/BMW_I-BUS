.class public Lorg/acra/dialog/CrashReportDialog;
.super Landroid/app/Activity;
.source "CrashReportDialog.kt"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/acra/dialog/CrashReportDialog$a;
    }
.end annotation


# static fields
.field public static final b:Lorg/acra/dialog/CrashReportDialog$a;


# instance fields
.field private c:Landroid/widget/LinearLayout;

.field private d:Landroid/widget/EditText;

.field private e:Landroid/widget/EditText;

.field private f:Lorg/acra/g/a;

.field private g:Lorg/acra/config/i;

.field private h:Lorg/acra/dialog/d;

.field private i:I

.field protected j:Landroid/app/AlertDialog;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lorg/acra/dialog/CrashReportDialog$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/acra/dialog/CrashReportDialog$a;-><init>(Le/t/d/g;)V

    sput-object v0, Lorg/acra/dialog/CrashReportDialog;->b:Lorg/acra/dialog/CrashReportDialog$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private static final c(Lorg/acra/dialog/CrashReportDialog;Landroid/content/DialogInterface;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public static synthetic k(Lorg/acra/dialog/CrashReportDialog;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-static {p0, p1}, Lorg/acra/dialog/CrashReportDialog;->c(Lorg/acra/dialog/CrashReportDialog;Landroid/content/DialogInterface;)V

    return-void
.end method


# virtual methods
.method protected a(Landroid/view/View;)V
    .locals 1

    const-string v0, "v"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lorg/acra/dialog/CrashReportDialog;->c:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    const-string v0, "scrollable"

    invoke-static {v0}, Le/t/d/i;->r(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method protected b(Landroid/os/Bundle;)V
    .locals 7

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    iget-object v1, p0, Lorg/acra/dialog/CrashReportDialog;->g:Lorg/acra/config/i;

    const-string v2, "dialogConfiguration"

    const/4 v3, 0x0

    if-nez v1, :cond_0

    invoke-static {v2}, Le/t/d/i;->r(Ljava/lang/String;)V

    move-object v1, v3

    :cond_0
    invoke-virtual {v1}, Lorg/acra/config/i;->k()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-lez v6, :cond_1

    const/4 v6, 0x1

    goto :goto_0

    :cond_1
    const/4 v6, 0x0

    :goto_0
    if-eqz v6, :cond_2

    goto :goto_1

    :cond_2
    move-object v1, v3

    :goto_1
    if-eqz v1, :cond_3

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3
    :cond_3
    iget-object v1, p0, Lorg/acra/dialog/CrashReportDialog;->g:Lorg/acra/config/i;

    if-nez v1, :cond_4

    invoke-static {v2}, Le/t/d/i;->r(Ljava/lang/String;)V

    move-object v1, v3

    :cond_4
    invoke-virtual {v1}, Lorg/acra/config/i;->h()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v6

    if-eqz v6, :cond_5

    goto :goto_2

    :cond_5
    const/4 v4, 0x0

    :goto_2
    if-eqz v4, :cond_6

    goto :goto_3

    :cond_6
    move-object v1, v3

    :goto_3
    if-eqz v1, :cond_7

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    .line 4
    :cond_7
    invoke-virtual {p0, p1}, Lorg/acra/dialog/CrashReportDialog;->d(Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 5
    iget-object v1, p0, Lorg/acra/dialog/CrashReportDialog;->g:Lorg/acra/config/i;

    if-nez v1, :cond_8

    invoke-static {v2}, Le/t/d/i;->r(Ljava/lang/String;)V

    move-object v1, v3

    :cond_8
    invoke-virtual {v1}, Lorg/acra/config/i;->f()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_9

    const v1, 0x104000a

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v4, "getString(android.R.string.ok)"

    invoke-static {v1, v4}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_9
    invoke-virtual {p1, v1, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 6
    iget-object v1, p0, Lorg/acra/dialog/CrashReportDialog;->g:Lorg/acra/config/i;

    if-nez v1, :cond_a

    invoke-static {v2}, Le/t/d/i;->r(Ljava/lang/String;)V

    goto :goto_4

    :cond_a
    move-object v3, v1

    :goto_4
    invoke-virtual {v3}, Lorg/acra/config/i;->d()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_b

    const/high16 v1, 0x1040000

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "getString(android.R.string.cancel)"

    invoke-static {v1, v2}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_b
    invoke-virtual {p1, v1, p0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 7
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    const-string v0, "dialogBuilder.create()"

    invoke-static {p1, v0}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/acra/dialog/CrashReportDialog;->m(Landroid/app/AlertDialog;)V

    .line 8
    invoke-virtual {p0}, Lorg/acra/dialog/CrashReportDialog;->g()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1, v5}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 9
    invoke-virtual {p0}, Lorg/acra/dialog/CrashReportDialog;->g()Landroid/app/AlertDialog;

    move-result-object p1

    new-instance v0, Lorg/acra/dialog/a;

    invoke-direct {v0, p0}, Lorg/acra/dialog/a;-><init>(Lorg/acra/dialog/CrashReportDialog;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 10
    invoke-virtual {p0}, Lorg/acra/dialog/CrashReportDialog;->g()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method protected d(Landroid/os/Bundle;)Landroid/view/View;
    .locals 7

    .line 1
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2
    iget v1, p0, Lorg/acra/dialog/CrashReportDialog;->i:I

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 3
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFocusable(Z)V

    .line 5
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFocusableInTouchMode(Z)V

    .line 6
    iget-object v1, p0, Lorg/acra/dialog/CrashReportDialog;->c:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const-string v1, "scrollable"

    invoke-static {v1}, Le/t/d/i;->r(Ljava/lang/String;)V

    move-object v1, v2

    :cond_0
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 7
    invoke-virtual {p0}, Lorg/acra/dialog/CrashReportDialog;->j()Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/acra/dialog/CrashReportDialog;->a(Landroid/view/View;)V

    .line 8
    invoke-virtual {p0}, Lorg/acra/dialog/CrashReportDialog;->e()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 9
    invoke-virtual {v1}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    iget v4, p0, Lorg/acra/dialog/CrashReportDialog;->i:I

    invoke-virtual {v1}, Landroid/view/View;->getPaddingRight()I

    move-result v5

    invoke-virtual {v1}, Landroid/view/View;->getPaddingBottom()I

    move-result v6

    invoke-virtual {v1, v3, v4, v5, v6}, Landroid/view/View;->setPadding(IIII)V

    .line 10
    invoke-virtual {p0, v1}, Lorg/acra/dialog/CrashReportDialog;->a(Landroid/view/View;)V

    if-eqz p1, :cond_1

    const-string v1, "comment"

    .line 11
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    move-object v1, v2

    .line 12
    :goto_0
    invoke-virtual {p0, v1}, Lorg/acra/dialog/CrashReportDialog;->f(Ljava/lang/CharSequence;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/acra/dialog/CrashReportDialog;->a(Landroid/view/View;)V

    iput-object v1, p0, Lorg/acra/dialog/CrashReportDialog;->d:Landroid/widget/EditText;

    .line 13
    :cond_2
    invoke-virtual {p0}, Lorg/acra/dialog/CrashReportDialog;->h()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 14
    invoke-virtual {v1}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    iget v4, p0, Lorg/acra/dialog/CrashReportDialog;->i:I

    invoke-virtual {v1}, Landroid/view/View;->getPaddingRight()I

    move-result v5

    invoke-virtual {v1}, Landroid/view/View;->getPaddingBottom()I

    move-result v6

    invoke-virtual {v1, v3, v4, v5, v6}, Landroid/view/View;->setPadding(IIII)V

    .line 15
    invoke-virtual {p0, v1}, Lorg/acra/dialog/CrashReportDialog;->a(Landroid/view/View;)V

    if-eqz p1, :cond_3

    const-string v1, "email"

    .line 16
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 17
    :cond_3
    invoke-virtual {p0, v2}, Lorg/acra/dialog/CrashReportDialog;->i(Ljava/lang/CharSequence;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/acra/dialog/CrashReportDialog;->a(Landroid/view/View;)V

    iput-object p1, p0, Lorg/acra/dialog/CrashReportDialog;->e:Landroid/widget/EditText;

    :cond_4
    return-object v0
.end method

.method protected e()Landroid/view/View;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/dialog/CrashReportDialog;->g:Lorg/acra/config/i;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "dialogConfiguration"

    invoke-static {v0}, Le/t/d/i;->r(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    invoke-virtual {v0}, Lorg/acra/config/i;->a()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    move-object v0, v1

    :goto_1
    if-eqz v0, :cond_3

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    return-object v1
.end method

.method protected f(Ljava/lang/CharSequence;)Landroid/widget/EditText;
    .locals 2

    .line 1
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x2

    .line 2
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setLines(I)V

    if-eqz p1, :cond_0

    .line 3
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-object v0
.end method

.method protected g()Landroid/app/AlertDialog;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/acra/dialog/CrashReportDialog;->j:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-string v0, "dialog"

    invoke-static {v0}, Le/t/d/i;->r(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method protected h()Landroid/view/View;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/dialog/CrashReportDialog;->g:Lorg/acra/config/i;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "dialogConfiguration"

    invoke-static {v0}, Le/t/d/i;->r(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    invoke-virtual {v0}, Lorg/acra/config/i;->c()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    move-object v0, v1

    :goto_1
    if-eqz v0, :cond_3

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    return-object v1
.end method

.method protected i(Ljava/lang/CharSequence;)Landroid/widget/EditText;
    .locals 3

    .line 1
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2
    invoke-virtual {v0}, Landroid/widget/EditText;->setSingleLine()V

    const/16 v1, 0x21

    .line 3
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    if-nez p1, :cond_1

    .line 4
    iget-object p1, p0, Lorg/acra/dialog/CrashReportDialog;->f:Lorg/acra/g/a;

    if-nez p1, :cond_0

    const-string p1, "sharedPreferencesFactory"

    invoke-static {p1}, Le/t/d/i;->r(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_0
    invoke-virtual {p1}, Lorg/acra/g/a;->a()Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v1, "acra.user.email"

    const-string v2, ""

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_1
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method protected j()Landroid/view/View;
    .locals 4

    .line 1
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lorg/acra/dialog/CrashReportDialog;->g:Lorg/acra/config/i;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const-string v1, "dialogConfiguration"

    invoke-static {v1}, Le/t/d/i;->r(Ljava/lang/String;)V

    move-object v1, v2

    :cond_0
    invoke-virtual {v1}, Lorg/acra/config/i;->j()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_2

    move-object v2, v1

    :cond_2
    if-eqz v2, :cond_3

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    return-object v0
.end method

.method protected l()I
    .locals 4

    .line 1
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 2
    invoke-virtual {p0}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x10104d3

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3
    iget v0, v0, Landroid/util/TypedValue;->data:I

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/TypedValue;->complexToDimensionPixelSize(ILandroid/util/DisplayMetrics;)I

    move-result v0

    goto :goto_0

    :cond_0
    const/16 v0, 0xa

    :goto_0
    return v0
.end method

.method protected m(Landroid/app/AlertDialog;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iput-object p1, p0, Lorg/acra/dialog/CrashReportDialog;->j:Landroid/app/AlertDialog;

    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 5

    const-string v0, "dialog"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "helper"

    const/4 v0, 0x0

    const/4 v1, -0x1

    if-ne p2, v1, :cond_5

    .line 1
    iget-object p2, p0, Lorg/acra/dialog/CrashReportDialog;->d:Landroid/widget/EditText;

    const-string v1, ""

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_1

    :cond_0
    move-object p2, v1

    .line 2
    :cond_1
    iget-object v2, p0, Lorg/acra/dialog/CrashReportDialog;->f:Lorg/acra/g/a;

    if-nez v2, :cond_2

    const-string v2, "sharedPreferencesFactory"

    invoke-static {v2}, Le/t/d/i;->r(Ljava/lang/String;)V

    move-object v2, v0

    :cond_2
    invoke-virtual {v2}, Lorg/acra/g/a;->a()Landroid/content/SharedPreferences;

    move-result-object v2

    .line 3
    iget-object v3, p0, Lorg/acra/dialog/CrashReportDialog;->e:Landroid/widget/EditText;

    const-string v4, "acra.user.email"

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    :cond_3
    invoke-interface {v2, v4, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    .line 4
    :goto_0
    iget-object v1, p0, Lorg/acra/dialog/CrashReportDialog;->h:Lorg/acra/dialog/d;

    if-nez v1, :cond_4

    invoke-static {p1}, Le/t/d/i;->r(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    move-object v0, v1

    :goto_1
    invoke-virtual {v0, p2, v3}, Lorg/acra/dialog/d;->h(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 5
    :cond_5
    iget-object p2, p0, Lorg/acra/dialog/CrashReportDialog;->h:Lorg/acra/dialog/d;

    if-nez p2, :cond_6

    invoke-static {p1}, Le/t/d/i;->r(Ljava/lang/String;)V

    goto :goto_2

    :cond_6
    move-object v0, p2

    :goto_2
    invoke-virtual {v0}, Lorg/acra/dialog/d;->b()V

    .line 6
    :goto_3
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 1
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 2
    :try_start_0
    new-instance v0, Lorg/acra/dialog/d;

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "intent"

    invoke-static {v1, v2}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, p0, v1}, Lorg/acra/dialog/d;-><init>(Landroid/content/Context;Landroid/content/Intent;)V

    iput-object v0, p0, Lorg/acra/dialog/CrashReportDialog;->h:Lorg/acra/dialog/d;

    .line 3
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/acra/dialog/CrashReportDialog;->c:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "scrollable"

    .line 4
    invoke-static {v0}, Le/t/d/i;->r(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 5
    new-instance v0, Lorg/acra/g/a;

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "applicationContext"

    invoke-static {v3, v4}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, p0, Lorg/acra/dialog/CrashReportDialog;->h:Lorg/acra/dialog/d;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v5, "helper"

    if-nez v4, :cond_1

    :try_start_1
    invoke-static {v5}, Le/t/d/i;->r(Ljava/lang/String;)V

    move-object v4, v1

    :cond_1
    invoke-virtual {v4}, Lorg/acra/dialog/d;->d()Lorg/acra/config/f;

    move-result-object v4

    invoke-direct {v0, v3, v4}, Lorg/acra/g/a;-><init>(Landroid/content/Context;Lorg/acra/config/f;)V

    iput-object v0, p0, Lorg/acra/dialog/CrashReportDialog;->f:Lorg/acra/g/a;

    .line 6
    iget-object v0, p0, Lorg/acra/dialog/CrashReportDialog;->h:Lorg/acra/dialog/d;

    if-nez v0, :cond_2

    invoke-static {v5}, Le/t/d/i;->r(Ljava/lang/String;)V

    move-object v0, v1

    :cond_2
    invoke-virtual {v0}, Lorg/acra/dialog/d;->d()Lorg/acra/config/f;

    move-result-object v0

    .line 7
    const-class v3, Lorg/acra/config/i;

    invoke-static {v0, v3}, Lorg/acra/config/b;->b(Lorg/acra/config/f;Ljava/lang/Class;)Lorg/acra/config/c;

    move-result-object v0

    check-cast v0, Lorg/acra/config/i;

    .line 8
    iput-object v0, p0, Lorg/acra/dialog/CrashReportDialog;->g:Lorg/acra/config/i;

    if-nez v0, :cond_3

    const-string v0, "dialogConfiguration"

    .line 9
    invoke-static {v0}, Le/t/d/i;->r(Ljava/lang/String;)V

    move-object v0, v1

    :cond_3
    invoke-virtual {v0}, Lorg/acra/config/i;->i()Ljava/lang/Integer;

    move-result-object v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eqz v3, :cond_5

    goto :goto_0

    :cond_5
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_6

    move-object v1, v0

    :cond_6
    if-eqz v1, :cond_7

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setTheme(I)V

    .line 10
    :cond_7
    invoke-virtual {p0}, Lorg/acra/dialog/CrashReportDialog;->l()I

    move-result v0

    iput v0, p0, Lorg/acra/dialog/CrashReportDialog;->i:I

    .line 11
    invoke-virtual {p0, p1}, Lorg/acra/dialog/CrashReportDialog;->b(Landroid/os/Bundle;)V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    .line 12
    :catch_0
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :goto_1
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "outState"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 2
    iget-object v0, p0, Lorg/acra/dialog/CrashReportDialog;->d:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "comment"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    iget-object v0, p0, Lorg/acra/dialog/CrashReportDialog;->e:Landroid/widget/EditText;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "email"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

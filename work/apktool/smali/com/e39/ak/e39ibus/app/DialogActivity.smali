.class public Lcom/e39/ak/e39ibus/app/DialogActivity;
.super Lorg/acra/dialog/CrashReportDialog;
.source "DialogActivity.java"


# instance fields
.field k:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/widget/EditText;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lorg/acra/dialog/CrashReportDialog;-><init>()V

    .line 2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/DialogActivity;->k:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic n(Lcom/e39/ak/e39ibus/app/DialogActivity;)Landroid/app/AlertDialog;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lorg/acra/dialog/CrashReportDialog;->g()Landroid/app/AlertDialog;

    move-result-object p0

    return-object p0
.end method

.method private o(Landroid/view/ViewGroup;)V
    .locals 4

    .line 1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 2
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 3
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_0

    .line 4
    check-cast v2, Landroid/view/ViewGroup;

    invoke-direct {p0, v2}, Lcom/e39/ak/e39ibus/app/DialogActivity;->o(Landroid/view/ViewGroup;)V

    goto :goto_1

    .line 5
    :cond_0
    instance-of v3, v2, Landroid/widget/EditText;

    if-eqz v3, :cond_1

    .line 6
    check-cast v2, Landroid/widget/EditText;

    .line 7
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/DialogActivity;->k:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 1
    invoke-super {p0, p1}, Lorg/acra/dialog/CrashReportDialog;->onCreate(Landroid/os/Bundle;)V

    .line 2
    :try_start_0
    iget-object p1, p0, Lorg/acra/dialog/CrashReportDialog;->j:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    .line 3
    check-cast p1, Landroid/view/ViewGroup;

    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/DialogActivity;->o(Landroid/view/ViewGroup;)V

    .line 4
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/DialogActivity;->k:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    const v1, 0x7f1202ce

    .line 6
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/DialogActivity;->k:Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    const-string v1, "LogEmail"

    const-string v2, ""

    .line 8
    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f1202d0

    .line 9
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 10
    invoke-virtual {p0}, Lorg/acra/dialog/CrashReportDialog;->g()Landroid/app/AlertDialog;

    move-result-object v1

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/DialogActivity$a;

    invoke-direct {v2, p0, v0, p1}, Lcom/e39/ak/e39ibus/app/DialogActivity$a;-><init>(Lcom/e39/ak/e39ibus/app/DialogActivity;Landroid/widget/EditText;Landroid/content/SharedPreferences;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 11
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

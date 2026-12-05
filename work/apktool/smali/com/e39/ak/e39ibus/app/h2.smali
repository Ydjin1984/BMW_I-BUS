.class public Lcom/e39/ak/e39ibus/app/h2;
.super Landroidx/fragment/app/s;
.source "MyFragmentAdapterDSP.java"


# direct methods
.method public constructor <init>(Landroidx/fragment/app/n;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Landroidx/fragment/app/s;-><init>(Landroidx/fragment/app/n;)V

    return-void
.end method


# virtual methods
.method public c()I
    .locals 1

    const/4 v0, 0x3

    return v0
.end method

.method public e(I)Ljava/lang/CharSequence;
    .locals 1

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 1
    :cond_0
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->v:Landroid/content/res/Resources;

    const v0, 0x7f1203fe

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2
    :cond_1
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->v:Landroid/content/res/Resources;

    const v0, 0x7f1203fc

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 3
    :cond_2
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->v:Landroid/content/res/Resources;

    const v0, 0x7f1203fa

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public p(I)Landroidx/fragment/app/Fragment;
    .locals 1

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 1
    :cond_0
    new-instance p1, Lcom/e39/ak/e39ibus/app/f1/b/c;

    invoke-direct {p1}, Lcom/e39/ak/e39ibus/app/f1/b/c;-><init>()V

    return-object p1

    .line 2
    :cond_1
    new-instance p1, Lcom/e39/ak/e39ibus/app/f1/b/b;

    invoke-direct {p1}, Lcom/e39/ak/e39ibus/app/f1/b/b;-><init>()V

    return-object p1

    .line 3
    :cond_2
    new-instance p1, Lcom/e39/ak/e39ibus/app/f1/b/a;

    invoke-direct {p1}, Lcom/e39/ak/e39ibus/app/f1/b/a;-><init>()V

    return-object p1
.end method

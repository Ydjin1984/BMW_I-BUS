.class public Lcom/e39/ak/e39ibus/app/i2;
.super Landroidx/fragment/app/s;
.source "MyFragmentAdapterVehicleInfo.java"


# instance fields
.field h:I


# direct methods
.method public constructor <init>(Landroidx/fragment/app/n;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Landroidx/fragment/app/s;-><init>(Landroidx/fragment/app/n;)V

    const/4 p1, 0x3

    .line 2
    iput p1, p0, Lcom/e39/ak/e39ibus/app/i2;->h:I

    .line 3
    iput p2, p0, Lcom/e39/ak/e39ibus/app/i2;->h:I

    return-void
.end method


# virtual methods
.method public c()I
    .locals 2

    .line 1
    iget v0, p0, Lcom/e39/ak/e39ibus/app/i2;->h:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x3

    return v0

    :cond_0
    const/4 v0, 0x4

    return v0
.end method

.method public e(I)Ljava/lang/CharSequence;
    .locals 4

    if-nez p1, :cond_0

    .line 1
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->v:Landroid/content/res/Resources;

    const v0, 0x7f120165

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 2
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->v:Landroid/content/res/Resources;

    const v0, 0x7f1203ba

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 v0, 0x3

    const/4 v1, 0x2

    if-ne p1, v1, :cond_2

    .line 3
    iget v2, p0, Lcom/e39/ak/e39ibus/app/i2;->h:I

    if-ne v2, v0, :cond_2

    .line 4
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->v:Landroid/content/res/Resources;

    const v0, 0x7f12006f

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    const v2, 0x7f1202c9

    if-ne p1, v1, :cond_3

    .line 5
    iget v3, p0, Lcom/e39/ak/e39ibus/app/i2;->h:I

    if-ne v3, v1, :cond_3

    .line 6
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->v:Landroid/content/res/Resources;

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    if-ne p1, v0, :cond_4

    .line 7
    iget p1, p0, Lcom/e39/ak/e39ibus/app/i2;->h:I

    if-ne p1, v0, :cond_4

    .line 8
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->v:Landroid/content/res/Resources;

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4
    const/4 p1, 0x0

    return-object p1
.end method

.method public p(I)Landroidx/fragment/app/Fragment;
    .locals 4

    if-nez p1, :cond_0

    .line 1
    new-instance p1, Lcom/e39/ak/e39ibus/app/r1/g;

    invoke-direct {p1}, Lcom/e39/ak/e39ibus/app/r1/g;-><init>()V

    return-object p1

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 2
    new-instance p1, Lcom/e39/ak/e39ibus/app/r1/f;

    invoke-direct {p1}, Lcom/e39/ak/e39ibus/app/r1/f;-><init>()V

    return-object p1

    :cond_1
    const/4 v0, 0x3

    const/4 v1, 0x2

    if-ne p1, v1, :cond_2

    .line 3
    iget v2, p0, Lcom/e39/ak/e39ibus/app/i2;->h:I

    if-ne v2, v0, :cond_2

    .line 4
    new-instance p1, Lcom/e39/ak/e39ibus/app/r1/a;

    invoke-direct {p1}, Lcom/e39/ak/e39ibus/app/r1/a;-><init>()V

    return-object p1

    :cond_2
    if-ne p1, v1, :cond_3

    .line 5
    iget v2, p0, Lcom/e39/ak/e39ibus/app/i2;->h:I

    if-ne v2, v1, :cond_3

    .line 6
    new-instance p1, Lcom/e39/ak/e39ibus/app/r1/d;

    invoke-direct {p1}, Lcom/e39/ak/e39ibus/app/r1/d;-><init>()V

    return-object p1

    :cond_3
    const/4 v2, 0x0

    if-ne p1, v0, :cond_4

    .line 7
    iget v3, p0, Lcom/e39/ak/e39ibus/app/i2;->h:I

    if-ne v3, v1, :cond_4

    return-object v2

    :cond_4
    if-ne p1, v0, :cond_5

    .line 8
    iget p1, p0, Lcom/e39/ak/e39ibus/app/i2;->h:I

    if-ne p1, v0, :cond_5

    .line 9
    new-instance p1, Lcom/e39/ak/e39ibus/app/r1/d;

    invoke-direct {p1}, Lcom/e39/ak/e39ibus/app/r1/d;-><init>()V

    return-object p1

    :cond_5
    return-object v2
.end method

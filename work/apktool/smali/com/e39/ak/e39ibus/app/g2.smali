.class public Lcom/e39/ak/e39ibus/app/g2;
.super Landroidx/fragment/app/s;
.source "MyFragmentAdapter.java"


# static fields
.field static h:Lcom/e39/ak/e39ibus/app/j2/a;

.field static i:Lcom/e39/ak/e39ibus/app/j2/b;

.field static j:Lcom/e39/ak/e39ibus/app/j2/e;

.field static k:Lcom/e39/ak/e39ibus/app/j2/d;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/j2/a;-><init>()V

    sput-object v0, Lcom/e39/ak/e39ibus/app/g2;->h:Lcom/e39/ak/e39ibus/app/j2/a;

    .line 2
    new-instance v0, Lcom/e39/ak/e39ibus/app/j2/b;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/j2/b;-><init>()V

    sput-object v0, Lcom/e39/ak/e39ibus/app/g2;->i:Lcom/e39/ak/e39ibus/app/j2/b;

    .line 3
    new-instance v0, Lcom/e39/ak/e39ibus/app/j2/e;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/j2/e;-><init>()V

    sput-object v0, Lcom/e39/ak/e39ibus/app/g2;->j:Lcom/e39/ak/e39ibus/app/j2/e;

    .line 4
    new-instance v0, Lcom/e39/ak/e39ibus/app/j2/d;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/j2/d;-><init>()V

    sput-object v0, Lcom/e39/ak/e39ibus/app/g2;->k:Lcom/e39/ak/e39ibus/app/j2/d;

    return-void
.end method

.method public constructor <init>(Landroidx/fragment/app/n;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Landroidx/fragment/app/s;-><init>(Landroidx/fragment/app/n;)V

    return-void
.end method


# virtual methods
.method public c()I
    .locals 1

    .line 1
    sget v0, Lcom/e39/ak/e39ibus/app/x2;->d0:I

    return v0
.end method

.method public e(I)Ljava/lang/CharSequence;
    .locals 1

    .line 1
    sget v0, Lcom/e39/ak/e39ibus/app/x2;->i0:I

    if-ne p1, v0, :cond_0

    .line 2
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->v:Landroid/content/res/Resources;

    const v0, 0x7f1203f9

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 3
    :cond_0
    sget v0, Lcom/e39/ak/e39ibus/app/x2;->j0:I

    if-ne p1, v0, :cond_1

    .line 4
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->v:Landroid/content/res/Resources;

    const v0, 0x7f1203fb

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 5
    :cond_1
    sget v0, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    if-ne p1, v0, :cond_2

    .line 6
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->v:Landroid/content/res/Resources;

    const v0, 0x7f1203fd

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 7
    :cond_2
    sget v0, Lcom/e39/ak/e39ibus/app/x2;->k0:I

    if-ne p1, v0, :cond_3

    const-string p1, "OBD"

    return-object p1

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method public p(I)Landroidx/fragment/app/Fragment;
    .locals 1

    .line 1
    sget v0, Lcom/e39/ak/e39ibus/app/x2;->i0:I

    if-ne p1, v0, :cond_0

    .line 2
    sget-object p1, Lcom/e39/ak/e39ibus/app/g2;->h:Lcom/e39/ak/e39ibus/app/j2/a;

    return-object p1

    .line 3
    :cond_0
    sget v0, Lcom/e39/ak/e39ibus/app/x2;->j0:I

    if-ne p1, v0, :cond_1

    .line 4
    sget-object p1, Lcom/e39/ak/e39ibus/app/g2;->i:Lcom/e39/ak/e39ibus/app/j2/b;

    return-object p1

    .line 5
    :cond_1
    sget v0, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    if-ne p1, v0, :cond_2

    .line 6
    sget-object p1, Lcom/e39/ak/e39ibus/app/g2;->j:Lcom/e39/ak/e39ibus/app/j2/e;

    return-object p1

    .line 7
    :cond_2
    sget v0, Lcom/e39/ak/e39ibus/app/x2;->k0:I

    if-ne p1, v0, :cond_3

    .line 8
    sget-object p1, Lcom/e39/ak/e39ibus/app/g2;->k:Lcom/e39/ak/e39ibus/app/j2/d;

    return-object p1

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

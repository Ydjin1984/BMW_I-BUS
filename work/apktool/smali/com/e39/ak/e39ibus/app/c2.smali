.class public Lcom/e39/ak/e39ibus/app/c2;
.super Ljava/lang/Object;
.source "MinMaxFilter.java"

# interfaces
.implements Landroid/text/InputFilter;


# instance fields
.field private a:I

.field private b:I

.field c:Landroid/content/Context;


# direct methods
.method public constructor <init>(IILandroid/content/Context;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p1, p0, Lcom/e39/ak/e39ibus/app/c2;->a:I

    .line 3
    iput p2, p0, Lcom/e39/ak/e39ibus/app/c2;->b:I

    .line 4
    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/c2;->c:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/e39/ak/e39ibus/app/c2;->a:I

    .line 7
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/e39/ak/e39ibus/app/c2;->b:I

    .line 8
    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/c2;->c:Landroid/content/Context;

    return-void
.end method

.method private a(III)Z
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-le p2, p1, :cond_0

    if-lt p3, p1, :cond_1

    if-gt p3, p2, :cond_1

    goto :goto_0

    :cond_0
    if-lt p3, p2, :cond_1

    if-gt p3, p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public filter(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;
    .locals 0

    const-string p2, ""

    const-string p3, "-"

    .line 1
    :try_start_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2
    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p4

    .line 3
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-eqz p5, :cond_0

    return-object p3

    :cond_0
    const/4 p5, 0x0

    .line 4
    invoke-virtual {p1, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p6

    if-nez p6, :cond_1

    invoke-virtual {p4, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p6

    if-eqz p6, :cond_2

    .line 5
    :cond_1
    invoke-virtual {p1, p3, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 6
    invoke-virtual {p4, p3, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p4

    const/4 p5, 0x1

    .line 7
    :cond_2
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    if-eqz p5, :cond_3

    mul-int/lit8 p1, p1, -0x1

    :cond_3
    const-string p3, "MinMaxFilter"

    .line 8
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p3, p4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 9
    iget p3, p0, Lcom/e39/ak/e39ibus/app/c2;->a:I

    iget p4, p0, Lcom/e39/ak/e39ibus/app/c2;->b:I

    invoke-direct {p0, p3, p4, p1}, Lcom/e39/ak/e39ibus/app/c2;->a(III)Z

    move-result p3

    if-eqz p3, :cond_4

    const/4 p1, 0x0

    return-object p1

    .line 10
    :cond_4
    iget p3, p0, Lcom/e39/ak/e39ibus/app/c2;->a:I

    if-ge p1, p3, :cond_5

    const/16 p4, 0xa

    if-lt p3, p4, :cond_5

    if-eqz p1, :cond_5

    mul-int/lit8 p1, p1, 0xa

    .line 11
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 12
    :cond_5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c2;->c:Landroid/content/Context;

    const p3, 0x7f120337

    invoke-virtual {p1, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string p3, "xx"

    iget p4, p0, Lcom/e39/ak/e39ibus/app/c2;->a:I

    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p3, p4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "yy"

    iget p4, p0, Lcom/e39/ak/e39ibus/app/c2;->b:I

    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p3, p4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 13
    new-instance p3, Lcom/e39/ak/e39ibus/app/e1;

    iget-object p4, p0, Lcom/e39/ak/e39ibus/app/c2;->c:Landroid/content/Context;

    invoke-direct {p3, p4}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    invoke-virtual {p3, p1}, Lcom/e39/ak/e39ibus/app/e1;->d(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p2
.end method

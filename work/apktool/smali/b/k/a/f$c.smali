.class Lb/k/a/f$c;
.super Lb/k/a/f$b;
.source "EmojiTextViewHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lb/k/a/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "c"
.end annotation


# instance fields
.field private final a:Lb/k/a/f$a;


# direct methods
.method constructor <init>(Landroid/widget/TextView;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Lb/k/a/f$b;-><init>()V

    .line 2
    new-instance v0, Lb/k/a/f$a;

    invoke-direct {v0, p1}, Lb/k/a/f$a;-><init>(Landroid/widget/TextView;)V

    iput-object v0, p0, Lb/k/a/f$c;->a:Lb/k/a/f$a;

    return-void
.end method

.method private f()Z
    .locals 1

    .line 1
    invoke-static {}, Landroidx/emoji2/text/f;->h()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method


# virtual methods
.method a([Landroid/text/InputFilter;)[Landroid/text/InputFilter;
    .locals 1

    .line 1
    invoke-direct {p0}, Lb/k/a/f$c;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    .line 2
    :cond_0
    iget-object v0, p0, Lb/k/a/f$c;->a:Lb/k/a/f$a;

    invoke-virtual {v0, p1}, Lb/k/a/f$a;->a([Landroid/text/InputFilter;)[Landroid/text/InputFilter;

    move-result-object p1

    return-object p1
.end method

.method public b()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lb/k/a/f$c;->a:Lb/k/a/f$a;

    invoke-virtual {v0}, Lb/k/a/f$a;->b()Z

    move-result v0

    return v0
.end method

.method c(Z)V
    .locals 1

    .line 1
    invoke-direct {p0}, Lb/k/a/f$c;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 2
    :cond_0
    iget-object v0, p0, Lb/k/a/f$c;->a:Lb/k/a/f$a;

    invoke-virtual {v0, p1}, Lb/k/a/f$a;->c(Z)V

    return-void
.end method

.method d(Z)V
    .locals 1

    .line 1
    invoke-direct {p0}, Lb/k/a/f$c;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lb/k/a/f$c;->a:Lb/k/a/f$a;

    invoke-virtual {v0, p1}, Lb/k/a/f$a;->i(Z)V

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lb/k/a/f$c;->a:Lb/k/a/f$a;

    invoke-virtual {v0, p1}, Lb/k/a/f$a;->d(Z)V

    :goto_0
    return-void
.end method

.method e(Landroid/text/method/TransformationMethod;)Landroid/text/method/TransformationMethod;
    .locals 1

    .line 1
    invoke-direct {p0}, Lb/k/a/f$c;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    .line 2
    :cond_0
    iget-object v0, p0, Lb/k/a/f$c;->a:Lb/k/a/f$a;

    invoke-virtual {v0, p1}, Lb/k/a/f$a;->e(Landroid/text/method/TransformationMethod;)Landroid/text/method/TransformationMethod;

    move-result-object p1

    return-object p1
.end method

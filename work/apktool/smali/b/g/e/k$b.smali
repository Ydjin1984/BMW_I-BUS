.class Lb/g/e/k$b;
.super Ljava/lang/Object;
.source "TypefaceCompatBaseImpl.java"

# interfaces
.implements Lb/g/e/k$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lb/g/e/k;->f(Landroidx/core/content/d/g$c;I)Landroidx/core/content/d/g$d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lb/g/e/k$c<",
        "Landroidx/core/content/d/g$d;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lb/g/e/k;


# direct methods
.method constructor <init>(Lb/g/e/k;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lb/g/e/k$b;->a:Lb/g/e/k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Ljava/lang/Object;)I
    .locals 0

    .line 1
    check-cast p1, Landroidx/core/content/d/g$d;

    invoke-virtual {p0, p1}, Lb/g/e/k$b;->c(Landroidx/core/content/d/g$d;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic b(Ljava/lang/Object;)Z
    .locals 0

    .line 1
    check-cast p1, Landroidx/core/content/d/g$d;

    invoke-virtual {p0, p1}, Lb/g/e/k$b;->d(Landroidx/core/content/d/g$d;)Z

    move-result p1

    return p1
.end method

.method public c(Landroidx/core/content/d/g$d;)I
    .locals 0

    .line 1
    invoke-virtual {p1}, Landroidx/core/content/d/g$d;->e()I

    move-result p1

    return p1
.end method

.method public d(Landroidx/core/content/d/g$d;)Z
    .locals 0

    .line 1
    invoke-virtual {p1}, Landroidx/core/content/d/g$d;->f()Z

    move-result p1

    return p1
.end method

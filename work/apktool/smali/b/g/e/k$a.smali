.class Lb/g/e/k$a;
.super Ljava/lang/Object;
.source "TypefaceCompatBaseImpl.java"

# interfaces
.implements Lb/g/e/k$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lb/g/e/k;->h([Lb/g/i/g$b;I)Lb/g/i/g$b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lb/g/e/k$c<",
        "Lb/g/i/g$b;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lb/g/e/k;


# direct methods
.method constructor <init>(Lb/g/e/k;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lb/g/e/k$a;->a:Lb/g/e/k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Ljava/lang/Object;)I
    .locals 0

    .line 1
    check-cast p1, Lb/g/i/g$b;

    invoke-virtual {p0, p1}, Lb/g/e/k$a;->c(Lb/g/i/g$b;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic b(Ljava/lang/Object;)Z
    .locals 0

    .line 1
    check-cast p1, Lb/g/i/g$b;

    invoke-virtual {p0, p1}, Lb/g/e/k$a;->d(Lb/g/i/g$b;)Z

    move-result p1

    return p1
.end method

.method public c(Lb/g/i/g$b;)I
    .locals 0

    .line 1
    invoke-virtual {p1}, Lb/g/i/g$b;->e()I

    move-result p1

    return p1
.end method

.method public d(Lb/g/i/g$b;)Z
    .locals 0

    .line 1
    invoke-virtual {p1}, Lb/g/i/g$b;->f()Z

    move-result p1

    return p1
.end method

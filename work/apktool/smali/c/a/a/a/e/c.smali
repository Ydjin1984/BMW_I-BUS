.class public abstract Lc/a/a/a/e/c;
.super Ljava/lang/Object;
.source "ValueFormatter.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(FLc/a/a/a/c/a;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lc/a/a/a/e/c;->d(F)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public b(Lc/a/a/a/d/c;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-virtual {p1}, Lc/a/a/a/d/c;->l()F

    move-result p1

    invoke-virtual {p0, p1}, Lc/a/a/a/e/c;->d(F)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public c(FLc/a/a/a/d/c;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lc/a/a/a/e/c;->d(F)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public d(F)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-static {p1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.class public Lc/c/a/d/a;
.super Ljava/lang/Object;
.source "Location.java"


# instance fields
.field private a:Ljava/math/BigDecimal;

.field private b:Ljava/math/BigDecimal;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Ljava/math/BigDecimal;

    invoke-direct {v0, p1}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lc/c/a/d/a;->a:Ljava/math/BigDecimal;

    .line 3
    new-instance p1, Ljava/math/BigDecimal;

    invoke-direct {p1, p2}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lc/c/a/d/a;->b:Ljava/math/BigDecimal;

    return-void
.end method


# virtual methods
.method public a()Ljava/math/BigDecimal;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/c/a/d/a;->a:Ljava/math/BigDecimal;

    return-object v0
.end method

.method public b()Ljava/math/BigDecimal;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/c/a/d/a;->b:Ljava/math/BigDecimal;

    return-object v0
.end method

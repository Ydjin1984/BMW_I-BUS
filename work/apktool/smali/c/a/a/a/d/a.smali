.class public Lc/a/a/a/d/a;
.super Lc/a/a/a/d/d;
.source "BarData.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lc/a/a/a/d/d<",
        "Lc/a/a/a/g/b/a;",
        ">;"
    }
.end annotation


# instance fields
.field private j:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lc/a/a/a/d/d;-><init>()V

    const v0, 0x3f59999a    # 0.85f

    .line 2
    iput v0, p0, Lc/a/a/a/d/a;->j:F

    return-void
.end method

.method public varargs constructor <init>([Lc/a/a/a/g/b/a;)V
    .locals 0

    .line 3
    invoke-direct {p0, p1}, Lc/a/a/a/d/d;-><init>([Lc/a/a/a/g/b/b;)V

    const p1, 0x3f59999a    # 0.85f

    .line 4
    iput p1, p0, Lc/a/a/a/d/a;->j:F

    return-void
.end method


# virtual methods
.method public s()F
    .locals 1

    .line 1
    iget v0, p0, Lc/a/a/a/d/a;->j:F

    return v0
.end method

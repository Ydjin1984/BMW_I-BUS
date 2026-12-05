.class public Lc/a/a/a/d/c;
.super Lc/a/a/a/d/j;
.source "BarEntry.java"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "ParcelCreator"
    }
.end annotation


# instance fields
.field private f:[F

.field private g:[Lc/a/a/a/f/f;

.field private h:F

.field private i:F


# direct methods
.method public constructor <init>(FF)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lc/a/a/a/d/j;-><init>(FF)V

    return-void
.end method


# virtual methods
.method public l()F
    .locals 1

    .line 1
    invoke-super {p0}, Lc/a/a/a/d/g;->l()F

    move-result v0

    return v0
.end method

.method public p()F
    .locals 1

    .line 1
    iget v0, p0, Lc/a/a/a/d/c;->h:F

    return v0
.end method

.method public q()F
    .locals 1

    .line 1
    iget v0, p0, Lc/a/a/a/d/c;->i:F

    return v0
.end method

.method public r()[Lc/a/a/a/f/f;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/a/a/a/d/c;->g:[Lc/a/a/a/f/f;

    return-object v0
.end method

.method public s()[F
    .locals 1

    .line 1
    iget-object v0, p0, Lc/a/a/a/d/c;->f:[F

    return-object v0
.end method

.method public t()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lc/a/a/a/d/c;->f:[F

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

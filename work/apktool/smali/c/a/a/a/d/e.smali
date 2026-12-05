.class public abstract Lc/a/a/a/d/e;
.super Lc/a/a/a/d/i;
.source "BarLineScatterCandleBubbleDataSet.java"

# interfaces
.implements Lc/a/a/a/g/b/b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lc/a/a/a/d/j;",
        ">",
        "Lc/a/a/a/d/i<",
        "TT;>;",
        "Lc/a/a/a/g/b/b<",
        "TT;>;"
    }
.end annotation


# instance fields
.field protected x:I


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1, p2}, Lc/a/a/a/d/i;-><init>(Ljava/util/List;Ljava/lang/String;)V

    const/16 p1, 0xff

    const/16 p2, 0xbb

    const/16 v0, 0x73

    .line 2
    invoke-static {p1, p2, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    iput p1, p0, Lc/a/a/a/d/e;->x:I

    return-void
.end method


# virtual methods
.method public p()I
    .locals 1

    .line 1
    iget v0, p0, Lc/a/a/a/d/e;->x:I

    return v0
.end method

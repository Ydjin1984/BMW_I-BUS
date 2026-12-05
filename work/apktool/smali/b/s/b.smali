.class public Lb/s/b;
.super Lb/s/q;
.source "AutoTransition.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lb/s/q;-><init>()V

    .line 2
    invoke-direct {p0}, Lb/s/b;->p0()V

    return-void
.end method

.method private p0()V
    .locals 3

    const/4 v0, 0x1

    .line 1
    invoke-virtual {p0, v0}, Lb/s/q;->m0(I)Lb/s/q;

    .line 2
    new-instance v1, Lb/s/d;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Lb/s/d;-><init>(I)V

    invoke-virtual {p0, v1}, Lb/s/q;->e0(Lb/s/m;)Lb/s/q;

    move-result-object v1

    new-instance v2, Lb/s/c;

    invoke-direct {v2}, Lb/s/c;-><init>()V

    .line 3
    invoke-virtual {v1, v2}, Lb/s/q;->e0(Lb/s/m;)Lb/s/q;

    move-result-object v1

    new-instance v2, Lb/s/d;

    invoke-direct {v2, v0}, Lb/s/d;-><init>(I)V

    .line 4
    invoke-virtual {v1, v2}, Lb/s/q;->e0(Lb/s/m;)Lb/s/q;

    return-void
.end method

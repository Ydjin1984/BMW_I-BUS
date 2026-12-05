.class public Lb/e/a/m/k;
.super Lb/e/a/m/i;
.source "VirtualLayout.java"


# instance fields
.field private L0:I

.field private M0:I

.field private N0:I

.field private O0:I

.field private P0:I

.field private Q0:I

.field private R0:I

.field private S0:I

.field private T0:Z

.field private U0:I

.field private V0:I

.field protected W0:Lb/e/a/m/m/b$a;

.field X0:Lb/e/a/m/m/b$b;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lb/e/a/m/i;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lb/e/a/m/k;->L0:I

    .line 3
    iput v0, p0, Lb/e/a/m/k;->M0:I

    .line 4
    iput v0, p0, Lb/e/a/m/k;->N0:I

    .line 5
    iput v0, p0, Lb/e/a/m/k;->O0:I

    .line 6
    iput v0, p0, Lb/e/a/m/k;->P0:I

    .line 7
    iput v0, p0, Lb/e/a/m/k;->Q0:I

    .line 8
    iput v0, p0, Lb/e/a/m/k;->R0:I

    .line 9
    iput v0, p0, Lb/e/a/m/k;->S0:I

    .line 10
    iput-boolean v0, p0, Lb/e/a/m/k;->T0:Z

    .line 11
    iput v0, p0, Lb/e/a/m/k;->U0:I

    .line 12
    iput v0, p0, Lb/e/a/m/k;->V0:I

    .line 13
    new-instance v0, Lb/e/a/m/m/b$a;

    invoke-direct {v0}, Lb/e/a/m/m/b$a;-><init>()V

    iput-object v0, p0, Lb/e/a/m/k;->W0:Lb/e/a/m/m/b$a;

    const/4 v0, 0x0

    .line 14
    iput-object v0, p0, Lb/e/a/m/k;->X0:Lb/e/a/m/m/b$b;

    return-void
.end method


# virtual methods
.method public b(Lb/e/a/m/f;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lb/e/a/m/k;->k1()V

    return-void
.end method

.method public k1()V
    .locals 3

    const/4 v0, 0x0

    .line 1
    :goto_0
    iget v1, p0, Lb/e/a/m/i;->K0:I

    if-ge v0, v1, :cond_1

    .line 2
    iget-object v1, p0, Lb/e/a/m/i;->J0:[Lb/e/a/m/e;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    const/4 v2, 0x1

    .line 3
    invoke-virtual {v1, v2}, Lb/e/a/m/e;->L0(Z)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public l1(Ljava/util/HashSet;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashSet<",
            "Lb/e/a/m/e;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1
    :goto_0
    iget v2, p0, Lb/e/a/m/i;->K0:I

    if-ge v1, v2, :cond_1

    .line 2
    iget-object v2, p0, Lb/e/a/m/i;->J0:[Lb/e/a/m/e;

    aget-object v2, v2, v1

    .line 3
    invoke-virtual {p1, v2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public m1()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lb/e/a/m/k;->T0:Z

    return v0
.end method

.class public Lb/e/a/m/l;
.super Lb/e/a/m/e;
.source "WidgetContainer.java"


# instance fields
.field public J0:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lb/e/a/m/e;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lb/e/a/m/e;-><init>()V

    .line 2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lb/e/a/m/l;->J0:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public c(Lb/e/a/m/e;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lb/e/a/m/l;->J0:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2
    invoke-virtual {p1}, Lb/e/a/m/e;->I()Lb/e/a/m/e;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3
    invoke-virtual {p1}, Lb/e/a/m/e;->I()Lb/e/a/m/e;

    move-result-object v0

    check-cast v0, Lb/e/a/m/l;

    .line 4
    invoke-virtual {v0, p1}, Lb/e/a/m/l;->k1(Lb/e/a/m/e;)V

    .line 5
    :cond_0
    invoke-virtual {p1, p0}, Lb/e/a/m/e;->T0(Lb/e/a/m/e;)V

    return-void
.end method

.method public i1()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lb/e/a/m/e;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lb/e/a/m/l;->J0:Ljava/util/ArrayList;

    return-object v0
.end method

.method public j1()V
    .locals 4

    .line 1
    iget-object v0, p0, Lb/e/a/m/l;->J0:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    return-void

    .line 2
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 3
    iget-object v2, p0, Lb/e/a/m/l;->J0:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lb/e/a/m/e;

    .line 4
    instance-of v3, v2, Lb/e/a/m/l;

    if-eqz v3, :cond_1

    .line 5
    check-cast v2, Lb/e/a/m/l;

    invoke-virtual {v2}, Lb/e/a/m/l;->j1()V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public k1(Lb/e/a/m/e;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lb/e/a/m/l;->J0:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 2
    invoke-virtual {p1}, Lb/e/a/m/e;->o0()V

    return-void
.end method

.method public l1()V
    .locals 1

    .line 1
    iget-object v0, p0, Lb/e/a/m/l;->J0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public o0()V
    .locals 1

    .line 1
    iget-object v0, p0, Lb/e/a/m/l;->J0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 2
    invoke-super {p0}, Lb/e/a/m/e;->o0()V

    return-void
.end method

.method public q0(Lb/e/a/c;)V
    .locals 3

    .line 1
    invoke-super {p0, p1}, Lb/e/a/m/e;->q0(Lb/e/a/c;)V

    .line 2
    iget-object v0, p0, Lb/e/a/m/l;->J0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 3
    iget-object v2, p0, Lb/e/a/m/l;->J0:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lb/e/a/m/e;

    .line 4
    invoke-virtual {v2, p1}, Lb/e/a/m/e;->q0(Lb/e/a/c;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.class final Lcom/google/android/gms/oss/licenses/e;
.super Lb/n/b/a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lb/n/b/a<",
        "Ljava/util/List<",
        "Lc/b/a/a/a/a/a;",
        ">;>;"
    }
.end annotation


# instance fields
.field private p:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lc/b/a/a/a/a/a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1}, Lb/n/b/a;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private final E(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lc/b/a/a/a/a/a;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/google/android/gms/oss/licenses/e;->p:Ljava/util/List;

    invoke-super {p0, p1}, Lb/n/b/b;->f(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final synthetic B()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lb/n/b/b;->i()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lc/b/a/a/a/a/c;->e(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic f(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Ljava/util/List;

    invoke-direct {p0, p1}, Lcom/google/android/gms/oss/licenses/e;->E(Ljava/util/List;)V

    return-void
.end method

.method protected final p()V
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/oss/licenses/e;->p:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lcom/google/android/gms/oss/licenses/e;->E(Ljava/util/List;)V

    return-void

    :cond_0
    invoke-virtual {p0}, Lb/n/b/b;->h()V

    return-void
.end method

.method protected final q()V
    .locals 0

    invoke-virtual {p0}, Lb/n/b/b;->b()Z

    return-void
.end method

.class Lb/s/e$c;
.super Lb/s/n;
.source "FragmentTransitionSupport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lb/s/e;->t(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/lang/Object;Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/Object;

.field final synthetic b:Ljava/util/ArrayList;

.field final synthetic c:Ljava/lang/Object;

.field final synthetic d:Ljava/util/ArrayList;

.field final synthetic e:Ljava/lang/Object;

.field final synthetic f:Ljava/util/ArrayList;

.field final synthetic g:Lb/s/e;


# direct methods
.method constructor <init>(Lb/s/e;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/lang/Object;Ljava/util/ArrayList;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lb/s/e$c;->g:Lb/s/e;

    iput-object p2, p0, Lb/s/e$c;->a:Ljava/lang/Object;

    iput-object p3, p0, Lb/s/e$c;->b:Ljava/util/ArrayList;

    iput-object p4, p0, Lb/s/e$c;->c:Ljava/lang/Object;

    iput-object p5, p0, Lb/s/e$c;->d:Ljava/util/ArrayList;

    iput-object p6, p0, Lb/s/e$c;->e:Ljava/lang/Object;

    iput-object p7, p0, Lb/s/e$c;->f:Ljava/util/ArrayList;

    invoke-direct {p0}, Lb/s/n;-><init>()V

    return-void
.end method


# virtual methods
.method public c(Lb/s/m;)V
    .locals 3

    .line 1
    iget-object p1, p0, Lb/s/e$c;->a:Ljava/lang/Object;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 2
    iget-object v1, p0, Lb/s/e$c;->g:Lb/s/e;

    iget-object v2, p0, Lb/s/e$c;->b:Ljava/util/ArrayList;

    invoke-virtual {v1, p1, v2, v0}, Lb/s/e;->q(Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 3
    :cond_0
    iget-object p1, p0, Lb/s/e$c;->c:Ljava/lang/Object;

    if-eqz p1, :cond_1

    .line 4
    iget-object v1, p0, Lb/s/e$c;->g:Lb/s/e;

    iget-object v2, p0, Lb/s/e$c;->d:Ljava/util/ArrayList;

    invoke-virtual {v1, p1, v2, v0}, Lb/s/e;->q(Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 5
    :cond_1
    iget-object p1, p0, Lb/s/e$c;->e:Ljava/lang/Object;

    if-eqz p1, :cond_2

    .line 6
    iget-object v1, p0, Lb/s/e$c;->g:Lb/s/e;

    iget-object v2, p0, Lb/s/e$c;->f:Ljava/util/ArrayList;

    invoke-virtual {v1, p1, v2, v0}, Lb/s/e;->q(Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    :cond_2
    return-void
.end method

.method public e(Lb/s/m;)V
    .locals 0

    .line 1
    invoke-virtual {p1, p0}, Lb/s/m;->P(Lb/s/m$f;)Lb/s/m;

    return-void
.end method

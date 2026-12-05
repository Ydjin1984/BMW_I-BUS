.class Lb/s/q$b;
.super Lb/s/n;
.source "TransitionSet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lb/s/q;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "b"
.end annotation


# instance fields
.field a:Lb/s/q;


# direct methods
.method constructor <init>(Lb/s/q;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lb/s/n;-><init>()V

    .line 2
    iput-object p1, p0, Lb/s/q$b;->a:Lb/s/q;

    return-void
.end method


# virtual methods
.method public c(Lb/s/m;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lb/s/q$b;->a:Lb/s/q;

    iget-boolean v0, p1, Lb/s/q;->O:Z

    if-nez v0, :cond_0

    .line 2
    invoke-virtual {p1}, Lb/s/m;->a0()V

    .line 3
    iget-object p1, p0, Lb/s/q$b;->a:Lb/s/q;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lb/s/q;->O:Z

    :cond_0
    return-void
.end method

.method public e(Lb/s/m;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lb/s/q$b;->a:Lb/s/q;

    iget v1, v0, Lb/s/q;->N:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Lb/s/q;->N:I

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 2
    iput-boolean v1, v0, Lb/s/q;->O:Z

    .line 3
    invoke-virtual {v0}, Lb/s/m;->p()V

    .line 4
    :cond_0
    invoke-virtual {p1, p0}, Lb/s/m;->P(Lb/s/m$f;)Lb/s/m;

    return-void
.end method

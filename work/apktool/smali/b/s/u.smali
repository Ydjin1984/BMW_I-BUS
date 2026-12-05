.class Lb/s/u;
.super Lb/s/z;
.source "ViewGroupOverlayApi14.java"

# interfaces
.implements Lb/s/w;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lb/s/z;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;Landroid/view/View;)V

    return-void
.end method

.method static g(Landroid/view/ViewGroup;)Lb/s/u;
    .locals 0

    .line 1
    invoke-static {p0}, Lb/s/z;->e(Landroid/view/View;)Lb/s/z;

    move-result-object p0

    check-cast p0, Lb/s/u;

    return-object p0
.end method


# virtual methods
.method public a(Landroid/view/View;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lb/s/z;->a:Lb/s/z$a;

    invoke-virtual {v0, p1}, Lb/s/z$a;->b(Landroid/view/View;)V

    return-void
.end method

.method public c(Landroid/view/View;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lb/s/z;->a:Lb/s/z$a;

    invoke-virtual {v0, p1}, Lb/s/z$a;->g(Landroid/view/View;)V

    return-void
.end method

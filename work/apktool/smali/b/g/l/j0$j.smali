.class Lb/g/l/j0$j;
.super Lb/g/l/j0$i;
.source "WindowInsetsCompat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lb/g/l/j0;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "j"
.end annotation


# instance fields
.field private n:Lb/g/e/b;

.field private o:Lb/g/e/b;

.field private p:Lb/g/e/b;


# direct methods
.method constructor <init>(Lb/g/l/j0;Landroid/view/WindowInsets;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lb/g/l/j0$i;-><init>(Lb/g/l/j0;Landroid/view/WindowInsets;)V

    const/4 p1, 0x0

    .line 2
    iput-object p1, p0, Lb/g/l/j0$j;->n:Lb/g/e/b;

    .line 3
    iput-object p1, p0, Lb/g/l/j0$j;->o:Lb/g/e/b;

    .line 4
    iput-object p1, p0, Lb/g/l/j0$j;->p:Lb/g/e/b;

    return-void
.end method

.method constructor <init>(Lb/g/l/j0;Lb/g/l/j0$j;)V
    .locals 0

    .line 5
    invoke-direct {p0, p1, p2}, Lb/g/l/j0$i;-><init>(Lb/g/l/j0;Lb/g/l/j0$i;)V

    const/4 p1, 0x0

    .line 6
    iput-object p1, p0, Lb/g/l/j0$j;->n:Lb/g/e/b;

    .line 7
    iput-object p1, p0, Lb/g/l/j0$j;->o:Lb/g/e/b;

    .line 8
    iput-object p1, p0, Lb/g/l/j0$j;->p:Lb/g/e/b;

    return-void
.end method


# virtual methods
.method h()Lb/g/e/b;
    .locals 1

    .line 1
    iget-object v0, p0, Lb/g/l/j0$j;->o:Lb/g/e/b;

    if-nez v0, :cond_0

    .line 2
    iget-object v0, p0, Lb/g/l/j0$g;->h:Landroid/view/WindowInsets;

    .line 3
    invoke-virtual {v0}, Landroid/view/WindowInsets;->getMandatorySystemGestureInsets()Landroid/graphics/Insets;

    move-result-object v0

    invoke-static {v0}, Lb/g/e/b;->d(Landroid/graphics/Insets;)Lb/g/e/b;

    move-result-object v0

    iput-object v0, p0, Lb/g/l/j0$j;->o:Lb/g/e/b;

    .line 4
    :cond_0
    iget-object v0, p0, Lb/g/l/j0$j;->o:Lb/g/e/b;

    return-object v0
.end method

.method j()Lb/g/e/b;
    .locals 1

    .line 1
    iget-object v0, p0, Lb/g/l/j0$j;->n:Lb/g/e/b;

    if-nez v0, :cond_0

    .line 2
    iget-object v0, p0, Lb/g/l/j0$g;->h:Landroid/view/WindowInsets;

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemGestureInsets()Landroid/graphics/Insets;

    move-result-object v0

    invoke-static {v0}, Lb/g/e/b;->d(Landroid/graphics/Insets;)Lb/g/e/b;

    move-result-object v0

    iput-object v0, p0, Lb/g/l/j0$j;->n:Lb/g/e/b;

    .line 3
    :cond_0
    iget-object v0, p0, Lb/g/l/j0$j;->n:Lb/g/e/b;

    return-object v0
.end method

.method l()Lb/g/e/b;
    .locals 1

    .line 1
    iget-object v0, p0, Lb/g/l/j0$j;->p:Lb/g/e/b;

    if-nez v0, :cond_0

    .line 2
    iget-object v0, p0, Lb/g/l/j0$g;->h:Landroid/view/WindowInsets;

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getTappableElementInsets()Landroid/graphics/Insets;

    move-result-object v0

    invoke-static {v0}, Lb/g/e/b;->d(Landroid/graphics/Insets;)Lb/g/e/b;

    move-result-object v0

    iput-object v0, p0, Lb/g/l/j0$j;->p:Lb/g/e/b;

    .line 3
    :cond_0
    iget-object v0, p0, Lb/g/l/j0$j;->p:Lb/g/e/b;

    return-object v0
.end method

.method m(IIII)Lb/g/l/j0;
    .locals 1

    .line 1
    iget-object v0, p0, Lb/g/l/j0$g;->h:Landroid/view/WindowInsets;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/view/WindowInsets;->inset(IIII)Landroid/view/WindowInsets;

    move-result-object p1

    invoke-static {p1}, Lb/g/l/j0;->x(Landroid/view/WindowInsets;)Lb/g/l/j0;

    move-result-object p1

    return-object p1
.end method

.method public s(Lb/g/e/b;)V
    .locals 0

    return-void
.end method

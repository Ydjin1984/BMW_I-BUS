.class public Lc/a/a/a/h/a;
.super Lc/a/a/a/h/b;
.source "MoveViewJob.java"


# static fields
.field private static j:Lc/a/a/a/l/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lc/a/a/a/l/e<",
            "Lc/a/a/a/h/a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1
    new-instance v6, Lc/a/a/a/h/a;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lc/a/a/a/h/a;-><init>(Lc/a/a/a/l/i;FFLc/a/a/a/l/f;Landroid/view/View;)V

    const/4 v0, 0x2

    invoke-static {v0, v6}, Lc/a/a/a/l/e;->a(ILc/a/a/a/l/e$a;)Lc/a/a/a/l/e;

    move-result-object v0

    sput-object v0, Lc/a/a/a/h/a;->j:Lc/a/a/a/l/e;

    const/high16 v1, 0x3f000000    # 0.5f

    .line 2
    invoke-virtual {v0, v1}, Lc/a/a/a/l/e;->g(F)V

    return-void
.end method

.method public constructor <init>(Lc/a/a/a/l/i;FFLc/a/a/a/l/f;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p5}, Lc/a/a/a/h/b;-><init>(Lc/a/a/a/l/i;FFLc/a/a/a/l/f;Landroid/view/View;)V

    return-void
.end method

.method public static b(Lc/a/a/a/l/i;FFLc/a/a/a/l/f;Landroid/view/View;)Lc/a/a/a/h/a;
    .locals 1

    .line 1
    sget-object v0, Lc/a/a/a/h/a;->j:Lc/a/a/a/l/e;

    invoke-virtual {v0}, Lc/a/a/a/l/e;->b()Lc/a/a/a/l/e$a;

    move-result-object v0

    check-cast v0, Lc/a/a/a/h/a;

    .line 2
    iput-object p0, v0, Lc/a/a/a/h/b;->e:Lc/a/a/a/l/i;

    .line 3
    iput p1, v0, Lc/a/a/a/h/b;->f:F

    .line 4
    iput p2, v0, Lc/a/a/a/h/b;->g:F

    .line 5
    iput-object p3, v0, Lc/a/a/a/h/b;->h:Lc/a/a/a/l/f;

    .line 6
    iput-object p4, v0, Lc/a/a/a/h/b;->i:Landroid/view/View;

    return-object v0
.end method

.method public static c(Lc/a/a/a/h/a;)V
    .locals 1

    .line 1
    sget-object v0, Lc/a/a/a/h/a;->j:Lc/a/a/a/l/e;

    invoke-virtual {v0, p0}, Lc/a/a/a/l/e;->c(Lc/a/a/a/l/e$a;)V

    return-void
.end method


# virtual methods
.method protected a()Lc/a/a/a/l/e$a;
    .locals 7

    .line 1
    new-instance v6, Lc/a/a/a/h/a;

    iget-object v1, p0, Lc/a/a/a/h/b;->e:Lc/a/a/a/l/i;

    iget v2, p0, Lc/a/a/a/h/b;->f:F

    iget v3, p0, Lc/a/a/a/h/b;->g:F

    iget-object v4, p0, Lc/a/a/a/h/b;->h:Lc/a/a/a/l/f;

    iget-object v5, p0, Lc/a/a/a/h/b;->i:Landroid/view/View;

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lc/a/a/a/h/a;-><init>(Lc/a/a/a/l/i;FFLc/a/a/a/l/f;Landroid/view/View;)V

    return-object v6
.end method

.method public run()V
    .locals 3

    .line 1
    iget-object v0, p0, Lc/a/a/a/h/b;->d:[F

    iget v1, p0, Lc/a/a/a/h/b;->f:F

    const/4 v2, 0x0

    aput v1, v0, v2

    .line 2
    iget v1, p0, Lc/a/a/a/h/b;->g:F

    const/4 v2, 0x1

    aput v1, v0, v2

    .line 3
    iget-object v1, p0, Lc/a/a/a/h/b;->h:Lc/a/a/a/l/f;

    invoke-virtual {v1, v0}, Lc/a/a/a/l/f;->e([F)V

    .line 4
    iget-object v0, p0, Lc/a/a/a/h/b;->e:Lc/a/a/a/l/i;

    iget-object v1, p0, Lc/a/a/a/h/b;->d:[F

    iget-object v2, p0, Lc/a/a/a/h/b;->i:Landroid/view/View;

    invoke-virtual {v0, v1, v2}, Lc/a/a/a/l/i;->e([FLandroid/view/View;)V

    .line 5
    invoke-static {p0}, Lc/a/a/a/h/a;->c(Lc/a/a/a/h/a;)V

    return-void
.end method

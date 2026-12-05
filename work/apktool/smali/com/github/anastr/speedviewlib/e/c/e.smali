.class public final Lcom/github/anastr/speedviewlib/e/c/e;
.super Lcom/github/anastr/speedviewlib/e/c/c;
.source "LineIndicator.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/github/anastr/speedviewlib/e/c/e$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/github/anastr/speedviewlib/e/c/c<",
        "Lcom/github/anastr/speedviewlib/e/c/e;",
        ">;"
    }
.end annotation


# static fields
.field public static final g:Lcom/github/anastr/speedviewlib/e/c/e$a;


# instance fields
.field private final h:Landroid/graphics/Path;

.field private final i:F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/github/anastr/speedviewlib/e/c/e$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/github/anastr/speedviewlib/e/c/e$a;-><init>(Le/t/d/g;)V

    sput-object v0, Lcom/github/anastr/speedviewlib/e/c/e;->g:Lcom/github/anastr/speedviewlib/e/c/e$a;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;F)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0, p1}, Lcom/github/anastr/speedviewlib/e/c/c;-><init>(Landroid/content/Context;)V

    iput p2, p0, Lcom/github/anastr/speedviewlib/e/c/e;->i:F

    .line 2
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/github/anastr/speedviewlib/e/c/e;->h:Landroid/graphics/Path;

    const/high16 p1, 0x41000000    # 8.0f

    .line 3
    invoke-virtual {p0, p1}, Lcom/github/anastr/speedviewlib/e/c/c;->a(F)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/github/anastr/speedviewlib/e/c/c;->o(F)V

    return-void
.end method


# virtual methods
.method public b(Landroid/graphics/Canvas;F)V
    .locals 2

    const-string v0, "canvas"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/high16 v0, 0x42b40000    # 90.0f

    add-float/2addr p2, v0

    .line 2
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->d()F

    move-result v0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->e()F

    move-result v1

    invoke-virtual {p1, p2, v0, v1}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 3
    iget-object p2, p0, Lcom/github/anastr/speedviewlib/e/c/e;->h:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->g()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 4
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public c()F
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->e()F

    move-result v0

    iget v1, p0, Lcom/github/anastr/speedviewlib/e/c/e;->i:F

    mul-float v0, v0, v1

    return v0
.end method

.method public p()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/e;->h:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 2
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/e;->h:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->d()F

    move-result v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->i()Lcom/github/anastr/speedviewlib/c;

    move-result-object v2

    if-nez v2, :cond_0

    invoke-static {}, Le/t/d/i;->n()V

    :cond_0
    invoke-virtual {v2}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 3
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/e;->h:Landroid/graphics/Path;

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->d()F

    move-result v1

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->e()F

    move-result v2

    iget v3, p0, Lcom/github/anastr/speedviewlib/e/c/e;->i:F

    mul-float v2, v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 4
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->g()Landroid/graphics/Paint;

    move-result-object v0

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 5
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->g()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->l()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 6
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->g()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->f()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

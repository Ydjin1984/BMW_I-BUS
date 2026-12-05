.class public abstract Lcom/github/anastr/speedviewlib/e/c/c;
.super Ljava/util/Observable;
.source "Indicator.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/github/anastr/speedviewlib/e/c/c$b;,
        Lcom/github/anastr/speedviewlib/e/c/c$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<I:",
        "Lcom/github/anastr/speedviewlib/e/c/c<",
        "+TI;>;>",
        "Ljava/util/Observable;"
    }
.end annotation


# static fields
.field public static final a:Lcom/github/anastr/speedviewlib/e/c/c$a;


# instance fields
.field private b:Landroid/graphics/Paint;

.field private final c:F

.field private d:Lcom/github/anastr/speedviewlib/c;

.field private e:F

.field private f:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/github/anastr/speedviewlib/e/c/c$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/github/anastr/speedviewlib/e/c/c$a;-><init>(Le/t/d/g;)V

    sput-object v0, Lcom/github/anastr/speedviewlib/e/c/c;->a:Lcom/github/anastr/speedviewlib/e/c/c$a;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/util/Observable;-><init>()V

    .line 2
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/c;->b:Landroid/graphics/Paint;

    .line 3
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v0, "context.resources"

    invoke-static {p1, v0}, Le/t/d/i;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/github/anastr/speedviewlib/e/c/c;->c:F

    const-wide v0, 0xff2196f3L

    long-to-int p1, v0

    .line 4
    iput p1, p0, Lcom/github/anastr/speedviewlib/e/c/c;->f:I

    .line 5
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/c;->b:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method public final a(F)F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/e/c/c;->c:F

    mul-float p1, p1, v0

    return p1
.end method

.method public abstract b(Landroid/graphics/Canvas;F)V
.end method

.method public c()F
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->e()F

    move-result v0

    return v0
.end method

.method public final d()F
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/c;->d:Lcom/github/anastr/speedviewlib/c;

    if-eqz v0, :cond_1

    if-nez v0, :cond_0

    invoke-static {}, Le/t/d/i;->n()V

    :cond_0
    invoke-virtual {v0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final e()F
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/c;->d:Lcom/github/anastr/speedviewlib/c;

    if-eqz v0, :cond_1

    if-nez v0, :cond_0

    invoke-static {}, Le/t/d/i;->n()V

    :cond_0
    invoke-virtual {v0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final f()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/e/c/c;->f:I

    return v0
.end method

.method protected final g()Landroid/graphics/Paint;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/c;->b:Landroid/graphics/Paint;

    return-object v0
.end method

.method public final h()F
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->e()F

    move-result v0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->c()F

    move-result v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->c()F

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->e()F

    move-result v0

    :goto_0
    return v0
.end method

.method protected final i()Lcom/github/anastr/speedviewlib/c;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/c;->d:Lcom/github/anastr/speedviewlib/c;

    return-object v0
.end method

.method public j()F
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/c;->d:Lcom/github/anastr/speedviewlib/c;

    if-eqz v0, :cond_1

    if-nez v0, :cond_0

    invoke-static {}, Le/t/d/i;->n()V

    :cond_0
    invoke-virtual {v0}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v0

    int-to-float v0, v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final k()F
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/e/c/c;->d:Lcom/github/anastr/speedviewlib/c;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/github/anastr/speedviewlib/c;->getSize()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Lcom/github/anastr/speedviewlib/a;->getPadding()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v0, v0, v2

    sub-float/2addr v1, v0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final l()F
    .locals 1

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/e/c/c;->e:F

    return v0
.end method

.method public final m(I)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/e/c/c;->f:I

    .line 2
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/e/c/c;->d:Lcom/github/anastr/speedviewlib/c;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->p()V

    .line 3
    :cond_0
    invoke-virtual {p0}, Ljava/util/Observable;->setChanged()V

    const/4 p1, 0x0

    .line 4
    invoke-virtual {p0, p1}, Ljava/util/Observable;->notifyObservers(Ljava/lang/Object;)V

    return-void
.end method

.method public final n(Lcom/github/anastr/speedviewlib/c;)Lcom/github/anastr/speedviewlib/e/c/c;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/github/anastr/speedviewlib/c;",
            ")TI;"
        }
    .end annotation

    const-string v0, "speedometer"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Ljava/util/Observable;->deleteObservers()V

    .line 2
    invoke-virtual {p0, p1}, Ljava/util/Observable;->addObserver(Ljava/util/Observer;)V

    .line 3
    iput-object p1, p0, Lcom/github/anastr/speedviewlib/e/c/c;->d:Lcom/github/anastr/speedviewlib/c;

    .line 4
    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->p()V

    return-object p0
.end method

.method public final o(F)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/github/anastr/speedviewlib/e/c/c;->e:F

    .line 2
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/e/c/c;->d:Lcom/github/anastr/speedviewlib/c;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/github/anastr/speedviewlib/e/c/c;->p()V

    .line 3
    :cond_0
    invoke-virtual {p0}, Ljava/util/Observable;->setChanged()V

    const/4 p1, 0x0

    .line 4
    invoke-virtual {p0, p1}, Ljava/util/Observable;->notifyObservers(Ljava/lang/Object;)V

    return-void
.end method

.method public abstract p()V
.end method

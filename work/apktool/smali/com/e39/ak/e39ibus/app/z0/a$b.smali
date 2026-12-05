.class Lcom/e39/ak/e39ibus/app/z0/a$b;
.super Lc/a/a/a/e/c;
.source "ConsumptionChart.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/z0/a;->b(I)Lcom/github/mikephil/charting/charts/BarChart;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/z0/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/z0/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/z0/a$b;->a:Lcom/e39/ak/e39ibus/app/z0/a;

    invoke-direct {p0}, Lc/a/a/a/e/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(FLc/a/a/a/c/a;)Ljava/lang/String;
    .locals 2

    .line 1
    :try_start_0
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/z0/a$b;->a:Lcom/e39/ak/e39ibus/app/z0/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/z0/a;->d:Lc/a/a/a/d/b;

    invoke-virtual {p2, p1}, Lc/a/a/a/d/i;->b(F)Ljava/util/List;

    move-result-object p1

    .line 2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-lez p2, :cond_0

    .line 3
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/z0/a$b;->a:Lcom/e39/ak/e39ibus/app/z0/a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/z0/a;->d:Lc/a/a/a/d/b;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/a/a/a/d/j;

    invoke-virtual {p2, v1}, Lc/a/a/a/d/i;->F(Lc/a/a/a/d/j;)I

    move-result p2

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/z0/a$b;->a:Lcom/e39/ak/e39ibus/app/z0/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/z0/a;->f:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge p2, v1, :cond_0

    .line 4
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/z0/a$b;->a:Lcom/e39/ak/e39ibus/app/z0/a;

    iget-object v1, p2, Lcom/e39/ak/e39ibus/app/z0/a;->f:Ljava/util/ArrayList;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/z0/a;->d:Lc/a/a/a/d/b;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lc/a/a/a/d/j;

    invoke-virtual {p2, p1}, Lc/a/a/a/d/i;->F(Lc/a/a/a/d/j;)I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    :cond_0
    const-string p1, ""

    return-object p1
.end method

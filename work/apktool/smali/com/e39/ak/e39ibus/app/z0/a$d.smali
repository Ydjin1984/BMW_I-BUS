.class Lcom/e39/ak/e39ibus/app/z0/a$d;
.super Ljava/lang/Object;
.source "ConsumptionChart.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/z0/a;->e()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/z0/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/z0/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/z0/a$d;->b:Lcom/e39/ak/e39ibus/app/z0/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/z0/a$d;->b:Lcom/e39/ak/e39ibus/app/z0/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {p1}, Lcom/github/mikephil/charting/charts/a;->getHighestVisibleX()F

    move-result p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a$d;->b:Lcom/e39/ak/e39ibus/app/z0/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/b;->getXChartMax()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float p1, p1, v0

    if-gez p1, :cond_0

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/z0/a$d;->b:Lcom/e39/ak/e39ibus/app/z0/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {p1}, Lcom/github/mikephil/charting/charts/a;->getLowestVisibleX()F

    move-result v0

    add-float/2addr v0, v1

    invoke-virtual {p1, v0}, Lcom/github/mikephil/charting/charts/a;->Q(F)V

    .line 3
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/z0/a$d;->b:Lcom/e39/ak/e39ibus/app/z0/a;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/z0/a;->a()V

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/z0/a$d;->b:Lcom/e39/ak/e39ibus/app/z0/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {p1}, Lcom/github/mikephil/charting/charts/a;->getHighestVisibleX()F

    move-result p1

    add-float/2addr p1, v1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/z0/a$d;->b:Lcom/e39/ak/e39ibus/app/z0/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/z0/a;->b:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/b;->getXChartMax()F

    move-result v0

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_1

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/z0/a$d;->b:Lcom/e39/ak/e39ibus/app/z0/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/z0/a;->h:Landroid/widget/ImageView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_1
    return-void
.end method

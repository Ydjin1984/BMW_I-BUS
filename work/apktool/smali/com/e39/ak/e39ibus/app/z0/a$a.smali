.class Lcom/e39/ak/e39ibus/app/z0/a$a;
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/z0/a$a;->a:Lcom/e39/ak/e39ibus/app/z0/a;

    invoke-direct {p0}, Lc/a/a/a/e/c;-><init>()V

    return-void
.end method


# virtual methods
.method public d(F)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-static {p1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.class final Lcom/jetradarmobile/snowfall/SnowfallView$b;
.super Ljava/lang/Object;
.source "SnowfallView.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jetradarmobile/snowfall/SnowfallView;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/jetradarmobile/snowfall/SnowfallView;

.field final synthetic c:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/jetradarmobile/snowfall/SnowfallView;Ljava/util/List;)V
    .locals 0

    iput-object p1, p0, Lcom/jetradarmobile/snowfall/SnowfallView$b;->b:Lcom/jetradarmobile/snowfall/SnowfallView;

    iput-object p2, p0, Lcom/jetradarmobile/snowfall/SnowfallView$b;->c:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jetradarmobile/snowfall/SnowfallView$b;->c:Ljava/util/List;

    .line 2
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jetradarmobile/snowfall/d;

    .line 3
    invoke-virtual {v1}, Lcom/jetradarmobile/snowfall/d;->g()V

    goto :goto_0

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/jetradarmobile/snowfall/SnowfallView$b;->b:Lcom/jetradarmobile/snowfall/SnowfallView;

    invoke-virtual {v0}, Landroid/view/View;->postInvalidateOnAnimation()V

    return-void
.end method

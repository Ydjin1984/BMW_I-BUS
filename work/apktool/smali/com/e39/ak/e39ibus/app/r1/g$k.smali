.class Lcom/e39/ak/e39ibus/app/r1/g$k;
.super Ljava/lang/Object;
.source "VehicleInfoFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/r1/g;->T1(Landroid/widget/ProgressBar;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/widget/ProgressBar;

.field final synthetic c:I

.field final synthetic d:Lcom/e39/ak/e39ibus/app/r1/g;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/r1/g;Landroid/widget/ProgressBar;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/g$k;->d:Lcom/e39/ak/e39ibus/app/r1/g;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/g$k;->b:Landroid/widget/ProgressBar;

    iput p3, p0, Lcom/e39/ak/e39ibus/app/r1/g$k;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/g$k;->b:Landroid/widget/ProgressBar;

    iget v1, p0, Lcom/e39/ak/e39ibus/app/r1/g$k;->c:I

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method

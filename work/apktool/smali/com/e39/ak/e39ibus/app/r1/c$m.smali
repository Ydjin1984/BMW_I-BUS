.class Lcom/e39/ak/e39ibus/app/r1/c$m;
.super Ljava/lang/Object;
.source "FaultMemory.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/r1/c;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/r1/c;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/r1/c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$m;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$m;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/c;->y0:Landroid/widget/ScrollView;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->removeAllViews()V

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$m;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/r1/c;->T1(Lcom/e39/ak/e39ibus/app/r1/c;)V

    return-void
.end method

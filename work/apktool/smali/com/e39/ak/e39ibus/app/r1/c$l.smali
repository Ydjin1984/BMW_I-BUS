.class Lcom/e39/ak/e39ibus/app/r1/c$l;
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$l;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$l;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/r1/c;->y0:Landroid/widget/ScrollView;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->removeAllViews()V

    .line 2
    new-instance p1, Lcom/e39/ak/e39ibus/app/r1/b/f;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/c$l;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/e39/ak/e39ibus/app/r1/b/f;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/r1/c$l;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/c;->p0:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-virtual {p1, v0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$l;->b:Lcom/e39/ak/e39ibus/app/r1/c;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p1, Lcom/e39/ak/e39ibus/app/r1/c;->A0:Ljava/util/ArrayList;

    return-void
.end method

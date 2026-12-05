.class Lcom/e39/ak/e39ibus/app/v1$b0;
.super Ljava/lang/Object;
.source "LightControl.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/v1;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/v1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/v1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$b0;->b:Lcom/e39/ak/e39ibus/app/v1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/v1;->f0:Z

    if-nez p1, :cond_0

    .line 2
    new-instance p1, Lcom/e39/ak/e39ibus/app/v1$d0;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$b0;->b:Lcom/e39/ak/e39ibus/app/v1;

    invoke-direct {p1, v0}, Lcom/e39/ak/e39ibus/app/v1$d0;-><init>(Lcom/e39/ak/e39ibus/app/v1;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    :cond_0
    return-void
.end method

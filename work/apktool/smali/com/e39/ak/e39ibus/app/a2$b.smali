.class Lcom/e39/ak/e39ibus/app/a2$b;
.super Ljava/lang/Object;
.source "MIDFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/a2;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/a2;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/a2;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/a2$b;->b:Lcom/e39/ak/e39ibus/app/a2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/a2$b;->b:Lcom/e39/ak/e39ibus/app/a2;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/a2;->A0:Lcom/e39/ak/e39ibus/app/b2;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/b2;->r()V

    return-void
.end method

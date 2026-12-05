.class Lcom/e39/ak/e39ibus/app/m1/a$f;
.super Ljava/lang/Object;
.source "ExpertFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/m1/a;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/m1/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/m1/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/m1/a$f;->b:Lcom/e39/ak/e39ibus/app/m1/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/m1/a$f;->b:Lcom/e39/ak/e39ibus/app/m1/a;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    const-wide v0, 0x2d5e941e38230125L    # 3.752828431227105E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroidx/core/content/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_0

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/m1/a$f;->b:Lcom/e39/ak/e39ibus/app/m1/a;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/m1/a;->U1()V

    goto :goto_0

    .line 3
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/m1/a$f;->b:Lcom/e39/ak/e39ibus/app/m1/a;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/m1/a;->W1()V

    :goto_0
    return-void
.end method

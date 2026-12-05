.class Lcom/e39/ak/e39ibus/app/c1$r0;
.super Ljava/lang/Object;
.source "CodingFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/c1;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/c1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/c1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$r0;->b:Lcom/e39/ak/e39ibus/app/c1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$r0;->b:Lcom/e39/ak/e39ibus/app/c1;

    new-instance v0, Lcom/e39/ak/e39ibus/app/b1/c;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/c1$r0;->b:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/e39/ak/e39ibus/app/b1/c;-><init>(Landroid/content/Context;)V

    iput-object v0, p1, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$r0;->b:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->s0:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-interface {v1, p1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, v0, Lcom/e39/ak/e39ibus/app/b1/c;->f:I

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$r0;->b:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v1, v0, Lcom/e39/ak/e39ibus/app/b1/c;->f:I

    const/16 v2, 0x14

    if-lt v1, v2, :cond_1

    const/16 p1, 0x24

    if-le v1, p1, :cond_0

    const-string p1, "LSZ"

    .line 4
    iput-object p1, v0, Lcom/e39/ak/e39ibus/app/b1/c;->e:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p1, "LCM"

    .line 5
    iput-object p1, v0, Lcom/e39/ak/e39ibus/app/b1/c;->e:Ljava/lang/String;

    .line 6
    :goto_0
    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/b1/c;->g()V

    goto :goto_1

    :cond_1
    const v1, 0x7f120328

    .line 7
    invoke-virtual {p1, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/e39/ak/e39ibus/app/b1/c;->a(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.class Lcom/e39/ak/e39ibus/app/j2/b$d;
.super Ljava/lang/Object;
.source "Control.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/b;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/b;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/b$d;->b:Lcom/e39/ak/e39ibus/app/j2/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1
    new-instance p1, Lcom/e39/ak/e39ibus/app/b1/c;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$d;->b:Lcom/e39/ak/e39ibus/app/j2/b;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/e39/ak/e39ibus/app/b1/c;-><init>(Landroid/content/Context;)V

    .line 2
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    const-string v1, "LCM CI"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p1, Lcom/e39/ak/e39ibus/app/b1/c;->f:I

    const/16 v1, 0x14

    if-lt v0, v1, :cond_1

    const/16 v1, 0x24

    if-le v0, v1, :cond_0

    const-string v0, "LSZ"

    .line 3
    iput-object v0, p1, Lcom/e39/ak/e39ibus/app/b1/c;->e:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, "LCM"

    .line 4
    iput-object v0, p1, Lcom/e39/ak/e39ibus/app/b1/c;->e:Ljava/lang/String;

    .line 5
    :goto_0
    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/b1/c;->g()V

    goto :goto_1

    .line 6
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/b$d;->b:Lcom/e39/ak/e39ibus/app/j2/b;

    const v1, 0x7f120328

    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/b1/c;->a(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

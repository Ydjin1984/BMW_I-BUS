.class Lcom/e39/ak/e39ibus/app/j2/d$e;
.super Ljava/lang/Object;
.source "OBDFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/d;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/d;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/d$e;->b:Lcom/e39/ak/e39ibus/app/j2/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/d$e;->b:Lcom/e39/ak/e39ibus/app/j2/d;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/d;->n0:Landroid/content/SharedPreferences;

    const-string v0, "DeepOBDPages"

    const-string v1, ""

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, ";"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 2
    :goto_0
    array-length v3, p1

    const/4 v4, 0x1

    if-ge v2, v3, :cond_2

    .line 3
    aget-object v3, p1, v2

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/j2/d$e;->b:Lcom/e39/ak/e39ibus/app/j2/d;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/j2/d;->l0:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/j2/d$e;->b:Lcom/e39/ak/e39ibus/app/j2/d;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/j2/d;->l0:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 4
    array-length v1, p1

    sub-int/2addr v1, v4

    if-ne v2, v1, :cond_0

    .line 5
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/d$e;->b:Lcom/e39/ak/e39ibus/app/j2/d;

    aget-object v2, p1, v0

    invoke-virtual {v1, v2}, Lcom/e39/ak/e39ibus/app/j2/d;->d2(Ljava/lang/String;)V

    goto :goto_1

    .line 6
    :cond_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/d$e;->b:Lcom/e39/ak/e39ibus/app/j2/d;

    add-int/2addr v2, v4

    aget-object v2, p1, v2

    invoke-virtual {v1, v2}, Lcom/e39/ak/e39ibus/app/j2/d;->d2(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    :goto_1
    if-nez v4, :cond_3

    .line 7
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/d$e;->b:Lcom/e39/ak/e39ibus/app/j2/d;

    aget-object p1, p1, v0

    invoke-virtual {v1, p1}, Lcom/e39/ak/e39ibus/app/j2/d;->d2(Ljava/lang/String;)V

    :cond_3
    return-void
.end method

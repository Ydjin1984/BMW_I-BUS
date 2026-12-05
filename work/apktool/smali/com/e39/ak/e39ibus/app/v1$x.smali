.class Lcom/e39/ak/e39ibus/app/v1$x;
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$x;->b:Lcom/e39/ak/e39ibus/app/v1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$x;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/v1;->U0:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$x;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget v1, v0, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    .line 3
    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->U0:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->remove(Ljava/lang/Object;)V

    .line 4
    invoke-static {}, Lcom/e39/ak/e39ibus/app/v1;->f2()V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$x;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget v1, v0, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    invoke-virtual {v0, p1, v1}, Lcom/e39/ak/e39ibus/app/v1;->W1(II)V

    .line 6
    sget-object v0, Lcom/e39/ak/e39ibus/app/v1;->I0:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v1$x;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget v1, v1, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 7
    :catch_0
    :try_start_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$x;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget v1, v0, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    .line 8
    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/v1;->U0:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->remove(Ljava/lang/Object;)V

    .line 9
    invoke-static {}, Lcom/e39/ak/e39ibus/app/v1;->f2()V

    .line 10
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$x;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget v1, v0, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    invoke-virtual {v0, p1, v1}, Lcom/e39/ak/e39ibus/app/v1;->W1(II)V

    .line 11
    sget-object p1, Lcom/e39/ak/e39ibus/app/v1;->I0:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v1$x;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget v0, v0, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 12
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 13
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$x;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/v1;->Q0:Lcom/e39/ak/e39ibus/app/e1;

    const-wide v0, 0x2d5edce238230125L    # 3.7877125380811877E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

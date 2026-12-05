.class Lcom/e39/ak/e39ibus/app/v1$r;
.super Ljava/lang/Object;
.source "LightControl.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/v1;->a2()V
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v1$r;->b:Lcom/e39/ak/e39ibus/app/v1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 10

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x1

    add-int/lit8 v3, p2, 0x1

    if-gt v1, v3, :cond_4

    .line 1
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/v1$r;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/v1;->W0:Ljava/lang/String;

    const-wide v4, 0x2d5edcfe38230125L    # 3.7877649728563602E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v4, :cond_2

    aget-object v6, v3, v5

    .line 2
    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/v1$r;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget v8, v7, Lcom/e39/ak/e39ibus/app/v1;->S0:I

    const/16 v9, 0x63

    if-ge v8, v9, :cond_1

    const-wide v7, 0x2d5edcf838230125L    # 3.787753736833109E-90

    .line 3
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    .line 4
    :try_start_0
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static {v7}, Lcom/e39/ak/e39ibus/app/v1;->q2(I)V

    .line 5
    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/v1$r;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/v1;->P0:Landroid/widget/EditText;

    sget-object v8, Lcom/e39/ak/e39ibus/app/v1;->G0:[I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    aget v6, v8, v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 6
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/v1$r;->b:Lcom/e39/ak/e39ibus/app/v1;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/v1;->M0:Landroid/widget/Button;

    invoke-virtual {v6}, Landroid/widget/Button;->performClick()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v6

    .line 7
    invoke-virtual {v6}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 8
    :cond_1
    iget-object v3, v7, Lcom/e39/ak/e39ibus/app/v1;->Q0:Lcom/e39/ak/e39ibus/app/e1;

    const v4, 0x7f1202e7

    invoke-virtual {v7, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto :goto_3

    :cond_2
    const/4 v2, 0x0

    :goto_3
    if-eqz v2, :cond_3

    goto :goto_4

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 9
    :cond_4
    :goto_4
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/v1$r;->b:Lcom/e39/ak/e39ibus/app/v1;

    invoke-virtual {p2}, Lcom/e39/ak/e39ibus/app/v1;->h2()V

    .line 10
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

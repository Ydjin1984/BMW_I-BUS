.class Lcom/e39/ak/e39ibus/app/r1/c$s;
.super Ljava/lang/Object;
.source "FaultMemory.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/r1/c;->c2(Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/widget/TableLayout;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/r1/c;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/r1/c;Landroid/widget/TableLayout;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->b:Landroid/widget/TableLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 15

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1
    :goto_0
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_14

    new-array v2, v0, [Ljava/lang/String;

    new-array v3, v0, [Ljava/lang/String;

    new-array v4, v0, [Ljava/lang/String;

    new-array v5, v0, [Ljava/lang/String;

    .line 2
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/r1/c;->m0:Z

    const/4 v7, 0x2

    const/4 v8, -0x1

    if-eqz v6, :cond_0

    .line 3
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/b/k;->e:Ljava/lang/String;

    .line 4
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/r1/b/k;->f:[Ljava/lang/String;

    .line 5
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/r1/b/k;->g:[Ljava/lang/String;

    .line 6
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/r1/b/k;->h:[Ljava/lang/String;

    .line 7
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/r1/b/k;->i:[Ljava/lang/String;

    move-object v14, v6

    move-object v6, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v14

    goto/16 :goto_6

    .line 8
    :cond_0
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/r1/c;->p0:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v9

    const/4 v10, 0x1

    sparse-switch v9, :sswitch_data_0

    :goto_1
    const/4 v6, -0x1

    goto :goto_2

    :sswitch_0
    const-string v9, "LCM/LSZ"

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    goto :goto_1

    :cond_1
    const/4 v6, 0x4

    goto :goto_2

    :sswitch_1
    const-string v9, "IHKA"

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_1

    :cond_2
    const/4 v6, 0x3

    goto :goto_2

    :sswitch_2
    const-string v9, "PDC"

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    goto :goto_1

    :cond_3
    const/4 v6, 0x2

    goto :goto_2

    :sswitch_3
    const-string v9, "DSP"

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4

    goto :goto_1

    :cond_4
    const/4 v6, 0x1

    goto :goto_2

    :sswitch_4
    const-string v9, "GM"

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    goto :goto_1

    :cond_5
    const/4 v6, 0x0

    :goto_2
    packed-switch v6, :pswitch_data_0

    goto/16 :goto_3

    .line 9
    :pswitch_0
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v9, v6, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/r1/c;->p0:Ljava/lang/String;

    invoke-virtual {v9, v6}, Lcom/e39/ak/e39ibus/app/r1/b/h;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v9, "LCM"

    invoke-virtual {v6, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 10
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/b/k;->d:[I

    aget v2, v2, v0

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/r1/b/d;->a(I)Ljava/lang/String;

    move-result-object v2

    new-array v6, v10, [Ljava/lang/String;

    .line 11
    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/r1/b/k;->d:[I

    aget v9, v9, v10

    invoke-static {v9}, Lcom/e39/ak/e39ibus/app/r1/b/d;->b(I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v6, v0

    goto/16 :goto_6

    .line 12
    :cond_6
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v9, v6, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/r1/c;->p0:Ljava/lang/String;

    invoke-virtual {v9, v6}, Lcom/e39/ak/e39ibus/app/r1/b/h;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v9, "LSZ"

    invoke-virtual {v6, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_a

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    const-string v9, "LM"

    invoke-virtual {v6, v9}, Lcom/e39/ak/e39ibus/app/r1/b/h;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v9, "LM2"

    invoke-virtual {v6, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_7

    goto :goto_5

    .line 13
    :cond_7
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v9, v6, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/r1/c;->p0:Ljava/lang/String;

    invoke-virtual {v9, v6}, Lcom/e39/ak/e39ibus/app/r1/b/h;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v9, "LME38"

    invoke-virtual {v6, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 14
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/b/k;->d:[I

    aget v2, v2, v0

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/r1/b/d;->c(I)Ljava/lang/String;

    move-result-object v2

    new-array v6, v10, [Ljava/lang/String;

    .line 15
    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/r1/b/k;->d:[I

    aget v9, v9, v10

    invoke-static {v9}, Lcom/e39/ak/e39ibus/app/r1/b/d;->b(I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v6, v0

    goto/16 :goto_6

    :cond_8
    :goto_3
    const-string v6, ""

    :cond_9
    :goto_4
    move-object v14, v6

    move-object v6, v2

    move-object v2, v14

    goto/16 :goto_6

    .line 16
    :cond_a
    :goto_5
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/b/k;->d:[I

    aget v2, v2, v0

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/r1/b/d;->d(I)Ljava/lang/String;

    move-result-object v2

    new-array v6, v10, [Ljava/lang/String;

    .line 17
    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/r1/b/k;->d:[I

    aget v9, v9, v10

    invoke-static {v9}, Lcom/e39/ak/e39ibus/app/r1/b/d;->b(I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v6, v0

    goto/16 :goto_6

    .line 18
    :pswitch_1
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v6, v2, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/c;->p0:Ljava/lang/String;

    invoke-virtual {v6, v2}, Lcom/e39/ak/e39ibus/app/r1/b/h;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/r1/b/k;->d:[I

    aget v6, v6, v0

    invoke-static {v2, v6}, Lcom/e39/ak/e39ibus/app/r1/b/c;->a(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 19
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/r1/b/k;->d:[I

    aget v6, v6, v10

    invoke-static {v6}, Lcom/e39/ak/e39ibus/app/r1/b/c;->b(I)[Ljava/lang/String;

    move-result-object v6

    goto/16 :goto_6

    .line 20
    :pswitch_2
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v6, v2, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v6, v6, Lcom/e39/ak/e39ibus/app/r1/b/h;->b:I

    if-nez v6, :cond_b

    .line 21
    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/b/k;->d:[I

    aget v2, v2, v0

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/r1/b/e;->d(I)Ljava/lang/String;

    move-result-object v2

    .line 22
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/r1/b/k;->d:[I

    aget v6, v6, v0

    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/r1/b/k;->d:[I

    aget v9, v9, v10

    invoke-static {v6, v9}, Lcom/e39/ak/e39ibus/app/r1/b/e;->f(II)[Ljava/lang/String;

    move-result-object v6

    goto/16 :goto_6

    .line 23
    :cond_b
    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget v2, v2, Lcom/e39/ak/e39ibus/app/r1/b/k;->b:I

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/r1/b/e;->g(I)I

    move-result v2

    .line 24
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/r1/b/e;->a(I)Ljava/lang/String;

    move-result-object v6

    .line 25
    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/r1/b/k;->d:[I

    aget v9, v9, v10

    invoke-static {v2, v9}, Lcom/e39/ak/e39ibus/app/r1/b/e;->c(II)[Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_4

    .line 26
    :pswitch_3
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v9, v6, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v9, v9, Lcom/e39/ak/e39ibus/app/r1/b/h;->b:I

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/r1/b/k;->d:[I

    aget v6, v6, v0

    invoke-static {v9, v6}, Lcom/e39/ak/e39ibus/app/r1/b/a;->f(II)Ljava/lang/String;

    move-result-object v6

    .line 27
    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v11, v9, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v11, v11, Lcom/e39/ak/e39ibus/app/r1/b/h;->b:I

    if-eq v11, v10, :cond_9

    new-array v2, v10, [Ljava/lang/String;

    .line 28
    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/r1/b/k;->d:[I

    aget v9, v9, v10

    invoke-static {v9}, Lcom/e39/ak/e39ibus/app/r1/b/a;->d(I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v2, v0

    goto/16 :goto_4

    .line 29
    :pswitch_4
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v6, v2, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/c;->p0:Ljava/lang/String;

    invoke-virtual {v6, v2}, Lcom/e39/ak/e39ibus/app/r1/b/h;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/r1/b/k;->d:[I

    aget v6, v6, v0

    invoke-static {v2, v6}, Lcom/e39/ak/e39ibus/app/r1/b/b;->g(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    new-array v6, v10, [Ljava/lang/String;

    .line 30
    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/r1/b/k;->d:[I

    aget v9, v9, v10

    invoke-static {v9}, Lcom/e39/ak/e39ibus/app/r1/b/b;->c(I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v6, v0

    .line 31
    :goto_6
    new-instance v9, Landroid/widget/TableRow;

    iget-object v10, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v10}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 32
    new-instance v10, Landroid/widget/TextView;

    iget-object v11, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v11}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v10, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 33
    iget-object v11, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/r1/c;->D0:Ljava/lang/String;

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 34
    invoke-virtual {v9, v10}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 35
    iget-object v10, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->b:Landroid/widget/TableLayout;

    invoke-virtual {v10, v9}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    .line 36
    new-instance v9, Landroid/widget/TableRow;

    iget-object v10, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v10}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 37
    new-instance v10, Landroid/widget/TextView;

    iget-object v11, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v11}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v10, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 38
    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 39
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v11, 0x17

    const v12, 0x7f060019

    if-lt v2, v11, :cond_c

    .line 40
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    iget-object v11, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v11}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v11

    invoke-virtual {v11}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v11

    invoke-virtual {v2, v12, v11}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v2

    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_7

    .line 41
    :cond_c
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v12}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_7
    const/high16 v2, 0x41a00000    # 20.0f

    .line 42
    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 43
    invoke-virtual {v9, v10}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 44
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->b:Landroid/widget/TableLayout;

    invoke-virtual {v2, v9}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    .line 45
    new-instance v2, Landroid/widget/TableRow;

    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v9}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v2, v9}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 46
    new-instance v9, Landroid/widget/TextView;

    iget-object v10, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v10}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 47
    iget-object v10, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    const v11, 0x7f12010a

    invoke-virtual {v10, v11}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 48
    invoke-virtual {v2, v9}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 49
    new-instance v9, Landroid/widget/TextView;

    iget-object v10, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v10}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 50
    iget-object v10, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v10, v10, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget v10, v10, Lcom/e39/ak/e39ibus/app/r1/b/k;->a:I

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v10, 0x800005

    .line 51
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 52
    invoke-virtual {v2, v9}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 53
    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->b:Landroid/widget/TableLayout;

    invoke-virtual {v9, v2}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    .line 54
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget v2, v2, Lcom/e39/ak/e39ibus/app/r1/b/k;->c:I

    if-eq v2, v8, :cond_d

    .line 55
    new-instance v2, Landroid/widget/TableRow;

    iget-object v8, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v8}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v2, v8}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 56
    new-instance v8, Landroid/widget/TextView;

    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v9}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 57
    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    const v11, 0x7f1202d9

    invoke-virtual {v9, v11}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 58
    invoke-virtual {v2, v8}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 59
    new-instance v8, Landroid/widget/TextView;

    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v9}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 60
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 61
    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget v9, v9, Lcom/e39/ak/e39ibus/app/r1/b/k;->c:I

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 62
    invoke-virtual {v2, v8}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 63
    iget-object v8, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->b:Landroid/widget/TableLayout;

    invoke-virtual {v8, v2}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    :cond_d
    const/4 v2, 0x0

    .line 64
    :goto_8
    array-length v8, v3

    const-string v9, "\t"

    const-string v11, "--"

    if-ge v2, v8, :cond_11

    .line 65
    aget-object v8, v3, v2

    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_10

    .line 66
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v9, v3, v2

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v3, v2

    .line 67
    new-instance v8, Landroid/widget/TableRow;

    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v9}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 68
    new-instance v9, Landroid/widget/TextView;

    iget-object v11, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v11}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v9, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 69
    aget-object v11, v3, v2

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 70
    invoke-virtual {v8, v9}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 71
    array-length v9, v4

    if-ge v2, v9, :cond_f

    array-length v9, v5

    if-ge v2, v9, :cond_f

    .line 72
    new-instance v9, Landroid/widget/TextView;

    iget-object v11, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v11}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v9, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 73
    aget-object v11, v4, v2

    const-string v12, "."

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_e

    .line 74
    aget-object v11, v4, v2

    aget-object v12, v4, v2

    const/16 v13, 0x2e

    invoke-virtual {v12, v13}, Ljava/lang/String;->indexOf(I)I

    move-result v12

    add-int/2addr v12, v7

    invoke-virtual {v11, v0, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    goto :goto_9

    .line 75
    :cond_e
    aget-object v11, v4, v2

    .line 76
    :goto_9
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " "

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v11, v5, v2

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 77
    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 78
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 79
    invoke-virtual {v8, v9}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 80
    :cond_f
    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->b:Landroid/widget/TableLayout;

    invoke-virtual {v9, v8}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    :cond_10
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_8

    .line 81
    :cond_11
    new-instance v2, Landroid/widget/TableRow;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 82
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 83
    invoke-virtual {v2, v3}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 84
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->b:Landroid/widget/TableLayout;

    invoke-virtual {v3, v2}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    .line 85
    array-length v2, v6

    const/4 v3, 0x0

    :goto_a
    if-ge v3, v2, :cond_13

    aget-object v4, v6, v3

    .line 86
    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_12

    .line 87
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 88
    new-instance v5, Landroid/widget/TableRow;

    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v7}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v5, v7}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 89
    new-instance v7, Landroid/widget/TextView;

    iget-object v8, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v8}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 90
    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 91
    invoke-virtual {v5, v7}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 92
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->b:Landroid/widget/TableLayout;

    invoke-virtual {v4, v5}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    :cond_12
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 93
    :cond_13
    new-instance v2, Landroid/widget/TableRow;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 94
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 95
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    const v5, 0x7f120109

    invoke-virtual {v4, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 96
    invoke-virtual {v2, v3}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 97
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 98
    new-instance v4, Ljava/lang/String;

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/e39/ak/e39ibus/app/r1/b/k;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/r1/b/k;->d:[I

    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 99
    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 100
    invoke-virtual {v2, v3}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 101
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->b:Landroid/widget/TableLayout;

    invoke-virtual {v3, v2}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 102
    :cond_14
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 103
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/r1/c$s;->c:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/c$s$a;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/r1/c$s$a;-><init>(Lcom/e39/ak/e39ibus/app/r1/c$s;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x8e6 -> :sswitch_4
        0x109a1 -> :sswitch_3
        0x134cf -> :sswitch_2
        0x2246b5 -> :sswitch_1
        0x2b01dfda -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.class public Lcom/e39/ak/e39ibus/app/b1/d;
.super Ljava/lang/Object;
.source "CodingDeclaration.java"


# instance fields
.field a:Landroid/content/Context;

.field public b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/e39/ak/e39ibus/app/b1/a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;ILandroid/content/Context;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/b1/d;->a:Landroid/content/Context;

    const-string p3, "LCM"

    .line 3
    invoke-virtual {p1, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    const-string p3, "GM"

    .line 4
    invoke-virtual {p1, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_1

    goto :goto_0

    :cond_1
    const-string p3, "DSP"

    .line 5
    invoke-virtual {p1, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 6
    :goto_0
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    .line 7
    :try_start_0
    invoke-virtual {p0, p2, p1}, Lcom/e39/ak/e39ibus/app/b1/d;->d(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lg/a/a/c/a; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 8
    :goto_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    return-void
.end method


# virtual methods
.method a(Ljava/lang/String;I)Z
    .locals 6

    .line 1
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, -0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "80"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v5, 0x7

    goto :goto_0

    :sswitch_1
    const-string v0, "40"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v5, 0x6

    goto :goto_0

    :sswitch_2
    const-string v0, "20"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v5, 0x5

    goto :goto_0

    :sswitch_3
    const-string v0, "10"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v5, 0x4

    goto :goto_0

    :sswitch_4
    const-string v0, "08"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v5, 0x3

    goto :goto_0

    :sswitch_5
    const-string v0, "04"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    :cond_5
    const/4 v5, 0x2

    goto :goto_0

    :sswitch_6
    const-string v0, "02"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_0

    :cond_6
    const/4 v5, 0x1

    goto :goto_0

    :sswitch_7
    const-string v0, "01"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto :goto_0

    :cond_7
    const/4 v5, 0x0

    :goto_0
    packed-switch v5, :pswitch_data_0

    return v3

    :pswitch_0
    const/16 p1, 0x80

    and-int/2addr p2, p1

    if-ne p2, p1, :cond_8

    const/4 v3, 0x1

    :cond_8
    return v3

    :pswitch_1
    const/16 p1, 0x40

    and-int/2addr p2, p1

    if-ne p2, p1, :cond_9

    const/4 v3, 0x1

    :cond_9
    return v3

    :pswitch_2
    const/16 p1, 0x20

    and-int/2addr p2, p1

    if-ne p2, p1, :cond_a

    const/4 v3, 0x1

    :cond_a
    return v3

    :pswitch_3
    const/16 p1, 0x10

    and-int/2addr p2, p1

    if-ne p2, p1, :cond_b

    const/4 v3, 0x1

    :cond_b
    return v3

    :pswitch_4
    const/16 p1, 0x8

    and-int/2addr p2, p1

    if-ne p2, p1, :cond_c

    const/4 v3, 0x1

    :cond_c
    return v3

    :pswitch_5
    and-int/lit8 p1, p2, 0x4

    if-ne p1, v1, :cond_d

    const/4 v3, 0x1

    :cond_d
    return v3

    :pswitch_6
    and-int/lit8 p1, p2, 0x2

    if-ne p1, v2, :cond_e

    const/4 v3, 0x1

    :cond_e
    return v3

    :pswitch_7
    and-int/lit8 p1, p2, 0x1

    if-ne p1, v4, :cond_f

    const/4 v3, 0x1

    :cond_f
    return v3

    nop

    :sswitch_data_0
    .sparse-switch
        0x601 -> :sswitch_7
        0x602 -> :sswitch_6
        0x604 -> :sswitch_5
        0x608 -> :sswitch_4
        0x61f -> :sswitch_3
        0x63e -> :sswitch_2
        0x67c -> :sswitch_1
        0x6f8 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method b([II)Lcom/e39/ak/e39ibus/app/b1/d;
    .locals 12

    const-string v0, "01"

    .line 1
    :try_start_0
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Blocknummer "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 2
    :goto_0
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_9

    .line 3
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/e39/ak/e39ibus/app/b1/a;

    iget v3, v3, Lcom/e39/ak/e39ibus/app/b1/a;->a:I

    if-ne p2, v3, :cond_8

    const/4 p2, 0x0

    .line 4
    :goto_1
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge p2, v3, :cond_9

    .line 5
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/e39/ak/e39ibus/app/b1/e;

    iget v3, v3, Lcom/e39/ak/e39ibus/app/b1/e;->c:I

    .line 6
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v4, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/b1/e;->b:Ljava/lang/String;

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v4

    .line 7
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v8, v8, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v8, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v8, v8, Lcom/e39/ak/e39ibus/app/b1/e;->i:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " Byteadr "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " Wordadr "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " SizeOfPSW "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v8, v8, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v8, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v8, v8, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 8
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Coding block "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " Length "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v8, p1

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    add-int/2addr v3, v4

    .line 9
    invoke-static {p1, v4, v3}, Ljava/util/Arrays;->copyOfRange([III)[I

    move-result-object v3

    const/4 v4, 0x0

    .line 10
    :goto_2
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v6, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v4, v6, :cond_7

    .line 11
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v6, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/e;->f:Ljava/lang/String;

    const-string v7, "FF"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v7, " "

    if-eqz v6, :cond_0

    .line 12
    :try_start_1
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v6, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/e$a;->b:Ljava/lang/String;

    const-string v8, ","

    const-string v9, ""

    invoke-virtual {v6, v8, v9}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/e39/ak/e39ibus/app/o1;->i(Ljava/lang/String;)[I

    move-result-object v6

    .line 13
    iget-object v8, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v8, v8, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v8, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v8, v8, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/e39/ak/e39ibus/app/b1/e$a;

    invoke-static {v6, v3}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v9

    iput-boolean v9, v8, Lcom/e39/ak/e39ibus/app/b1/e$a;->d:Z

    .line 14
    iget-object v8, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v8, v8, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v8, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v8, v8, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-boolean v8, v8, Lcom/e39/ak/e39ibus/app/b1/e$a;->d:Z

    .line 15
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v10, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v10, v10, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v10, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v10, v10, Lcom/e39/ak/e39ibus/app/b1/e;->i:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v10, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v10, v10, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v10, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v10, v10, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v10, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v10, v10, Lcom/e39/ak/e39ibus/app/b1/e$a;->c:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 16
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {v6}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 17
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v7, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-boolean v7, v7, Lcom/e39/ak/e39ibus/app/b1/e$a;->d:Z

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 18
    :cond_0
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v6, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/e;->f:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_5

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    .line 19
    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v6, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/e;->f:Ljava/lang/String;

    const-string v8, "02"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_5

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    .line 20
    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v6, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/e;->f:Ljava/lang/String;

    const-string v8, "04"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_5

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    .line 21
    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v6, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/e;->f:Ljava/lang/String;

    const-string v8, "08"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_5

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    .line 22
    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v6, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/e;->f:Ljava/lang/String;

    const-string v8, "10"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_5

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    .line 23
    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v6, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/e;->f:Ljava/lang/String;

    const-string v8, "20"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_5

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    .line 24
    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v6, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/e;->f:Ljava/lang/String;

    const-string v8, "40"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_5

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    .line 25
    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v6, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/e;->f:Ljava/lang/String;

    const-string v8, "80"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto/16 :goto_4

    .line 26
    :cond_1
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v6, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/e;->f:Ljava/lang/String;

    const/4 v8, 0x1

    invoke-virtual {v6, v8}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v9, 0x30

    if-ne v6, v9, :cond_2

    const/4 v6, 0x1

    goto :goto_3

    :cond_2
    const/4 v6, 0x0

    .line 27
    :goto_3
    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v9, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v9, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/b1/e;->f:Ljava/lang/String;

    invoke-static {v9, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v9

    .line 28
    iget-object v10, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v10, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v10, v10, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v10, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v10, v10, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v10, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v10, v10, Lcom/e39/ak/e39ibus/app/b1/e$a;->b:Ljava/lang/String;

    invoke-static {v10, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v10

    if-eqz v6, :cond_3

    shl-int/lit8 v10, v10, 0x4

    .line 29
    :cond_3
    aget v6, v3, v1

    and-int/2addr v6, v9

    if-ne v10, v6, :cond_4

    .line 30
    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v9, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v9, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/e39/ak/e39ibus/app/b1/e$a;

    iput-boolean v8, v9, Lcom/e39/ak/e39ibus/app/b1/e$a;->d:Z

    .line 31
    :cond_4
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v11, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v11, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/b1/e;->i:Ljava/lang/String;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v11, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v11, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/b1/e$a;->c:Ljava/lang/String;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v11, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v11, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/b1/e$a;->b:Ljava/lang/String;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v7, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-boolean v7, v7, Lcom/e39/ak/e39ibus/app/b1/e$a;->d:Z

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const-string v7, "CodingData"

    .line 32
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "masked "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " pswBits "

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_5

    .line 33
    :cond_5
    :goto_4
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v6, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/e;->f:Ljava/lang/String;

    aget v8, v3, v1

    invoke-virtual {p0, v6, v8}, Lcom/e39/ak/e39ibus/app/b1/d;->a(Ljava/lang/String;I)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 34
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v6, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v8, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v8, v8, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v8, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v8, v8, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v8, v8, Lcom/e39/ak/e39ibus/app/b1/e$a;->b:Ljava/lang/String;

    invoke-virtual {v8, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    iput-boolean v8, v6, Lcom/e39/ak/e39ibus/app/b1/e$a;->d:Z

    .line 35
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v9, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v9, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/b1/e;->i:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v9, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v9, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/b1/e$a;->c:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v9, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v9, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/b1/e$a;->b:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/e39/ak/e39ibus/app/b1/a;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v7, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/e39/ak/e39ibus/app/b1/e;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-boolean v7, v7, Lcom/e39/ak/e39ibus/app/b1/e$a;->d:Z

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :cond_6
    :goto_5
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_2

    :cond_7
    add-int/lit8 p2, p2, 0x1

    goto/16 :goto_1

    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_9
    return-object p0

    :catch_0
    move-exception p1

    .line 36
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method

.method public c(I)Ljava/lang/String;
    .locals 8

    const-string v0, "Test"

    const-string v1, "Setup::copyResources"

    .line 1
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/d;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v1

    .line 3
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/b1/d;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p1

    .line 4
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 5
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    .line 6
    :try_start_0
    new-instance v2, Ljava/io/FileOutputStream;

    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/b1/d;->a:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v3, 0x400

    new-array v4, v3, [B

    :goto_0
    const/4 v5, 0x0

    .line 7
    invoke-virtual {v1, v4, v5, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_0

    .line 8
    invoke-virtual {v2, v4, v5, v6}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 9
    :cond_0
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 10
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 11
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Setup::copyResources - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    return-object p1
.end method

.method d(ILjava/lang/String;)V
    .locals 21

    move-object/from16 v1, p0

    move/from16 v0, p1

    move-object/from16 v2, p2

    .line 1
    new-instance v3, Ljava/io/File;

    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/b1/d;->a:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v4

    const v5, 0x7f110006

    invoke-virtual {v1, v5}, Lcom/e39/ak/e39ibus/app/b1/d;->c(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2
    new-instance v4, Lg/a/a/a/c;

    invoke-direct {v4, v3}, Lg/a/a/a/c;-><init>(Ljava/io/File;)V

    const-string v3, "6t>sw)q;2(jFF:We5%k\u00b0"

    .line 3
    invoke-virtual {v4, v3}, Lg/a/a/a/c;->j(Ljava/lang/String;)V

    .line 4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 5
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_0

    .line 6
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "0"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 7
    :cond_0
    invoke-virtual {v4}, Lg/a/a/a/c;->h()Ljava/util/List;

    move-result-object v3

    .line 8
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const-string v8, " "

    if-eqz v6, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lg/a/a/e/f;

    .line 9
    invoke-virtual {v6}, Lg/a/a/e/f;->l()Ljava/lang/String;

    move-result-object v10

    const-string v11, "fileheader"

    .line 10
    invoke-static {v11, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v12, "DSP2.C02.txt"

    .line 11
    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1

    .line 12
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/b1/d;->a:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v6, v3}, Lg/a/a/a/c;->d(Lg/a/a/e/f;Ljava/lang/String;)V

    .line 13
    new-instance v3, Ljava/io/File;

    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/b1/d;->a:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v6

    invoke-direct {v3, v6, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 14
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v11, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    .line 15
    :goto_0
    invoke-virtual {v4}, Lg/a/a/a/c;->g()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    const-string v4, "LCM"

    .line 16
    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    const/4 v6, 0x2

    if-eqz v4, :cond_3

    goto :goto_1

    :cond_3
    const-string v4, "GM"

    .line 17
    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_1

    :cond_4
    const-string v4, "DSP"

    .line 18
    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_6

    if-ne v0, v7, :cond_5

    .line 19
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/b1/d;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f110003

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    goto :goto_1

    :cond_5
    if-ne v0, v6, :cond_6

    .line 20
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/b1/d;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f110004

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    .line 21
    :cond_6
    :goto_1
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 22
    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 23
    new-instance v4, Ljava/io/BufferedReader;

    invoke-direct {v4, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    const/4 v2, 0x0

    const/4 v0, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    .line 24
    :goto_2
    :try_start_0
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_22

    .line 25
    invoke-virtual {v12, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x0

    .line 26
    :goto_3
    array-length v14, v12

    if-ge v13, v14, :cond_7

    .line 27
    aget-object v14, v12, v13

    const-string v15, "{"

    invoke-virtual {v14, v15, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v14

    aput-object v14, v12, v13

    .line 28
    aget-object v14, v12, v13

    const-string v15, "}"

    invoke-virtual {v14, v15, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v14

    aput-object v14, v12, v13

    .line 29
    aget-object v14, v12, v13

    const-string v15, "("

    invoke-virtual {v14, v15, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v14

    aput-object v14, v12, v13

    .line 30
    aget-object v14, v12, v13

    const-string v15, ")"

    invoke-virtual {v14, v15, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v14

    aput-object v14, v12, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_3

    .line 31
    :cond_7
    aget-object v13, v12, v2

    const-string v14, "CODIERDATENBLOCK"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    const/4 v14, 0x5

    const/4 v15, 0x4

    const/16 v7, 0x10

    if-eqz v13, :cond_b

    if-eqz v0, :cond_9

    if-eqz v10, :cond_8

    .line 32
    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v13, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 33
    :cond_8
    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v10, 0x0

    .line 34
    :cond_9
    aget-object v0, v12, v6

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 35
    aget-object v0, v12, v6

    invoke-static {v0, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    move v11, v0

    goto :goto_4

    :cond_a
    add-int/lit8 v11, v11, 0x1

    .line 36
    :goto_4
    aget-object v0, v12, v15

    invoke-static {v0, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    .line 37
    aget-object v13, v12, v14

    const-string v9, "\""

    invoke-virtual {v13, v9, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    .line 38
    new-instance v13, Lcom/e39/ak/e39ibus/app/b1/a;

    invoke-direct {v13, v9, v0, v11}, Lcom/e39/ak/e39ibus/app/b1/a;-><init>(Ljava/lang/String;II)V

    goto :goto_5

    :cond_b
    move-object v13, v0

    .line 39
    :goto_5
    aget-object v0, v12, v2

    const-string v9, "PARZUWEISUNG_FSW"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v16, 0x9

    const/16 v17, 0x8

    const/16 v18, 0x7

    const/16 v19, 0x6

    const/4 v2, 0x3

    if-eqz v0, :cond_e

    if-eqz v10, :cond_c

    .line 40
    iget-object v0, v13, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 41
    :cond_c
    new-instance v0, Lcom/e39/ak/e39ibus/app/b1/e;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/b1/e;-><init>()V

    .line 42
    aget-object v10, v12, v6

    iget-object v9, v0, Lcom/e39/ak/e39ibus/app/b1/e;->j:Ljava/lang/String;

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 43
    aget-object v9, v12, v6

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_d

    .line 44
    aget-object v9, v12, v6

    invoke-static {v9, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v9

    iput v9, v0, Lcom/e39/ak/e39ibus/app/b1/e;->a:I

    goto :goto_6

    .line 45
    :cond_d
    iput v11, v0, Lcom/e39/ak/e39ibus/app/b1/e;->a:I

    .line 46
    :goto_6
    aget-object v2, v12, v2

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/e;->b:Ljava/lang/String;

    .line 47
    aget-object v2, v12, v15

    invoke-static {v2, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v0, Lcom/e39/ak/e39ibus/app/b1/e;->c:I

    .line 48
    aget-object v2, v12, v14

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/e;->d:Ljava/lang/String;

    .line 49
    aget-object v2, v12, v19

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/e;->e:Ljava/lang/String;

    .line 50
    aget-object v2, v12, v18

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/e;->f:Ljava/lang/String;

    .line 51
    aget-object v2, v12, v17

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/e;->g:Ljava/lang/String;

    .line 52
    aget-object v2, v12, v16

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/e;->h:Ljava/lang/String;

    const/16 v2, 0xb

    .line 53
    aget-object v2, v12, v2

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/e;->i:Ljava/lang/String;

    :goto_7
    move-object v10, v0

    goto/16 :goto_a

    :cond_e
    const/4 v9, 0x0

    .line 54
    aget-object v0, v12, v9

    const-string v9, "PARZUWEISUNG_PSW1"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    const-string v9, ","

    if-eqz v0, :cond_15

    .line 55
    :try_start_1
    invoke-virtual {v10}, Lcom/e39/ak/e39ibus/app/b1/e;->a()V

    .line 56
    array-length v0, v12

    if-le v0, v6, :cond_f

    .line 57
    iget-object v0, v10, Lcom/e39/ak/e39ibus/app/b1/e;->l:Lcom/e39/ak/e39ibus/app/b1/e$a;

    aget-object v7, v12, v6

    iput-object v7, v0, Lcom/e39/ak/e39ibus/app/b1/e$a;->a:Ljava/lang/String;

    .line 58
    :cond_f
    array-length v0, v12

    if-le v0, v2, :cond_10

    .line 59
    iget-object v0, v10, Lcom/e39/ak/e39ibus/app/b1/e;->l:Lcom/e39/ak/e39ibus/app/b1/e$a;

    aget-object v2, v12, v2

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/e$a;->b:Ljava/lang/String;

    .line 60
    :cond_10
    array-length v0, v12

    if-le v0, v15, :cond_11

    .line 61
    iget-object v0, v10, Lcom/e39/ak/e39ibus/app/b1/e;->l:Lcom/e39/ak/e39ibus/app/b1/e$a;

    aget-object v2, v12, v14

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/e$a;->c:Ljava/lang/String;

    .line 62
    :cond_11
    iget-object v0, v10, Lcom/e39/ak/e39ibus/app/b1/e;->l:Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/b1/e$a;->b:Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    iget v2, v10, Lcom/e39/ak/e39ibus/app/b1/e;->c:I

    if-ne v0, v2, :cond_14

    const/4 v0, 0x0

    .line 63
    :goto_8
    iget-object v2, v10, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_13

    .line 64
    iget-object v2, v10, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/b1/e$a;->b:Ljava/lang/String;

    iget-object v7, v10, Lcom/e39/ak/e39ibus/app/b1/e;->l:Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/b1/e$a;->b:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 65
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v10, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/b1/e$a;->c:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v10, Lcom/e39/ak/e39ibus/app/b1/e;->l:Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/b1/e$a;->c:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/e$a;->c:Ljava/lang/String;

    const/4 v0, 0x0

    goto :goto_9

    :cond_12
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_13
    const/4 v0, 0x1

    :goto_9
    if-eqz v0, :cond_14

    .line 66
    iget-object v0, v10, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    iget-object v2, v10, Lcom/e39/ak/e39ibus/app/b1/e;->l:Lcom/e39/ak/e39ibus/app/b1/e$a;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 67
    :cond_14
    iget-object v0, v10, Lcom/e39/ak/e39ibus/app/b1/e;->l:Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/b1/e$a;->b:Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :goto_a
    const/4 v2, 0x0

    goto/16 :goto_10

    :catch_0
    move-exception v0

    .line 68
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_a

    :cond_15
    const/16 v20, 0x0

    .line 69
    aget-object v0, v12, v20

    const-string v14, "PARZUWEISUNG_PSW2"

    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v10, Lcom/e39/ak/e39ibus/app/b1/e;->l:Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v7, v2, Lcom/e39/ak/e39ibus/app/b1/e$a;->b:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v7, v12, v6

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/e39/ak/e39ibus/app/b1/e$a;->b:Ljava/lang/String;

    .line 71
    iget-object v0, v10, Lcom/e39/ak/e39ibus/app/b1/e;->l:Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/b1/e$a;->b:Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    iget v2, v10, Lcom/e39/ak/e39ibus/app/b1/e;->c:I

    if-ne v0, v2, :cond_18

    const/4 v0, 0x0

    .line 72
    :goto_b
    iget-object v2, v10, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_17

    .line 73
    iget-object v2, v10, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/b1/e$a;->b:Ljava/lang/String;

    iget-object v7, v10, Lcom/e39/ak/e39ibus/app/b1/e;->l:Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/b1/e$a;->b:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 74
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v10, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/b1/e$a;->c:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v10, Lcom/e39/ak/e39ibus/app/b1/e;->l:Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/b1/e$a;->c:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/e$a;->c:Ljava/lang/String;

    const/4 v0, 0x0

    goto :goto_c

    :cond_16
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    :cond_17
    const/4 v0, 0x1

    :goto_c
    if-eqz v0, :cond_18

    .line 75
    iget-object v0, v10, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    iget-object v2, v10, Lcom/e39/ak/e39ibus/app/b1/e;->l:Lcom/e39/ak/e39ibus/app/b1/e$a;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 76
    :cond_18
    iget-object v0, v10, Lcom/e39/ak/e39ibus/app/b1/e;->l:Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/b1/e$a;->b:Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    goto/16 :goto_a

    :cond_19
    const/4 v14, 0x0

    .line 77
    aget-object v0, v12, v14

    const-string v14, "PARZUWEISUNG_DIR"

    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    if-eqz v10, :cond_1a

    .line 78
    iget-object v0, v13, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 79
    :cond_1a
    new-instance v0, Lcom/e39/ak/e39ibus/app/b1/e;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/b1/e;-><init>()V

    .line 80
    aget-object v9, v12, v6

    iget-object v10, v0, Lcom/e39/ak/e39ibus/app/b1/e;->j:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 81
    aget-object v9, v12, v6

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1b

    .line 82
    aget-object v9, v12, v6

    invoke-static {v9, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v9

    iput v9, v0, Lcom/e39/ak/e39ibus/app/b1/e;->a:I

    goto :goto_d

    .line 83
    :cond_1b
    iput v11, v0, Lcom/e39/ak/e39ibus/app/b1/e;->a:I

    .line 84
    :goto_d
    aget-object v2, v12, v2

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/e;->b:Ljava/lang/String;

    .line 85
    aget-object v2, v12, v15

    invoke-static {v2, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v0, Lcom/e39/ak/e39ibus/app/b1/e;->c:I

    const/4 v2, 0x5

    .line 86
    aget-object v2, v12, v2

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/e;->d:Ljava/lang/String;

    .line 87
    aget-object v2, v12, v19

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/e;->e:Ljava/lang/String;

    .line 88
    aget-object v2, v12, v18

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/e;->f:Ljava/lang/String;

    .line 89
    aget-object v2, v12, v17

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/e;->g:Ljava/lang/String;

    .line 90
    aget-object v2, v12, v16

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/e;->h:Ljava/lang/String;

    const/16 v2, 0xb

    .line 91
    aget-object v2, v12, v2

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/e;->i:Ljava/lang/String;

    goto/16 :goto_7

    :cond_1c
    const/4 v14, 0x0

    .line 92
    aget-object v0, v12, v14

    const-string v14, "UNBELEGT1"

    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    const-string v14, "UNBELEGT"

    if-eqz v0, :cond_1f

    if-eqz v10, :cond_1d

    .line 93
    :try_start_3
    iget-object v0, v13, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 94
    :cond_1d
    new-instance v0, Lcom/e39/ak/e39ibus/app/b1/e;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/b1/e;-><init>()V

    .line 95
    aget-object v9, v12, v6

    iget-object v10, v0, Lcom/e39/ak/e39ibus/app/b1/e;->j:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 96
    aget-object v9, v12, v6

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1e

    .line 97
    aget-object v9, v12, v6

    invoke-static {v9, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v9

    iput v9, v0, Lcom/e39/ak/e39ibus/app/b1/e;->a:I

    goto :goto_e

    .line 98
    :cond_1e
    iput v11, v0, Lcom/e39/ak/e39ibus/app/b1/e;->a:I

    .line 99
    :goto_e
    aget-object v2, v12, v2

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/e;->b:Ljava/lang/String;

    .line 100
    aget-object v2, v12, v15

    invoke-static {v2, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v0, Lcom/e39/ak/e39ibus/app/b1/e;->c:I

    const/4 v2, 0x5

    .line 101
    aget-object v2, v12, v2

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/e;->e:Ljava/lang/String;

    .line 102
    aget-object v2, v12, v19

    iput-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/e;->f:Ljava/lang/String;

    .line 103
    iput-object v14, v0, Lcom/e39/ak/e39ibus/app/b1/e;->i:Ljava/lang/String;

    goto/16 :goto_7

    :cond_1f
    const/4 v2, 0x0

    .line 104
    aget-object v0, v12, v2

    const-string v7, "UNBELEGT2"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 105
    invoke-virtual {v10}, Lcom/e39/ak/e39ibus/app/b1/e;->a()V

    .line 106
    iget-object v0, v10, Lcom/e39/ak/e39ibus/app/b1/e;->l:Lcom/e39/ak/e39ibus/app/b1/e$a;

    aget-object v7, v12, v6

    iput-object v7, v0, Lcom/e39/ak/e39ibus/app/b1/e$a;->b:Ljava/lang/String;

    .line 107
    iput-object v14, v0, Lcom/e39/ak/e39ibus/app/b1/e$a;->c:Ljava/lang/String;

    .line 108
    :goto_f
    iget-object v0, v10, Lcom/e39/ak/e39ibus/app/b1/e;->l:Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/b1/e$a;->b:Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    iget v7, v10, Lcom/e39/ak/e39ibus/app/b1/e;->c:I

    if-eq v0, v7, :cond_20

    .line 109
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v10, Lcom/e39/ak/e39ibus/app/b1/e;->l:Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v14, v7, Lcom/e39/ak/e39ibus/app/b1/e$a;->b:Ljava/lang/String;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v14, v12, v6

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v7, Lcom/e39/ak/e39ibus/app/b1/e$a;->b:Ljava/lang/String;

    goto :goto_f

    .line 110
    :cond_20
    iget-object v0, v10, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    iget-object v7, v10, Lcom/e39/ak/e39ibus/app/b1/e;->l:Lcom/e39/ak/e39ibus/app/b1/e$a;

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 111
    iget-object v0, v10, Lcom/e39/ak/e39ibus/app/b1/e;->l:Lcom/e39/ak/e39ibus/app/b1/e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/b1/e$a;->b:Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    :cond_21
    :goto_10
    move-object v0, v13

    const/4 v7, 0x1

    goto/16 :goto_2

    :cond_22
    if-eqz v0, :cond_24

    if-eqz v10, :cond_23

    .line 112
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 113
    :cond_23
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_11

    :catch_1
    move-exception v0

    .line 114
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_24
    :goto_11
    if-eqz v3, :cond_25

    .line 115
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 116
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    :cond_25
    return-void
.end method

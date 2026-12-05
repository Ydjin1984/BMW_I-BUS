.class Lcom/e39/ak/e39ibus/app/c1$a;
.super Landroid/content/BroadcastReceiver;
.source "CodingFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/c1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/c1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/c1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    const-string v0, "ID_BUS_INDEX"

    const-string v3, "ID_COD_INDEX"

    .line 1
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    const-string v5, "IBUS_IDENTITY"

    invoke-static {v4, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_13

    const-string v4, "IDENT_MESSAGE"

    .line 2
    invoke-virtual {v2, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v7

    const-string v8, "DSP"

    const-string v9, "LCM/LSZ"

    if-eqz v7, :cond_3

    .line 3
    invoke-virtual {v2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4
    :try_start_0
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/c1;->y0:Ljava/lang/String;

    invoke-static {v3, v9}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 5
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    invoke-virtual {v3, v0}, Lcom/e39/ak/e39ibus/app/b1/c;->a(Ljava/lang/String;)V

    goto :goto_0

    .line 6
    :cond_0
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/c1;->y0:Ljava/lang/String;

    invoke-static {v3, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 7
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/c1;->v0:Lcom/e39/ak/e39ibus/app/b1/f;

    invoke-virtual {v3, v0}, Lcom/e39/ak/e39ibus/app/b1/f;->a(Ljava/lang/String;)V

    goto :goto_0

    .line 8
    :cond_1
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/c1;->y0:Ljava/lang/String;

    const-string v4, "PDC"

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 9
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/c1;->w0:Lcom/e39/ak/e39ibus/app/m2;

    invoke-virtual {v3, v0}, Lcom/e39/ak/e39ibus/app/m2;->a(Ljava/lang/String;)V

    .line 10
    :cond_2
    :goto_0
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/c1;->s1:Landroid/widget/TextView;

    invoke-virtual {v3, v4, v0}, Lcom/e39/ak/e39ibus/app/c1;->p2(Landroid/widget/TextView;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_3

    :catch_0
    move-exception v0

    .line 11
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_3

    :cond_3
    const-string v4, "IDENT_DATA"

    .line 12
    invoke-virtual {v2, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v7

    const-string v10, ", HW: "

    const-string v11, ", SW: "

    const-string v12, ", DI: "

    const-string v13, ", CI: "

    const v14, 0x7f1200f6

    const-string v15, ": "

    const-string v6, ", "

    if-eqz v7, :cond_7

    .line 13
    invoke-virtual {v2, v4}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v0

    .line 14
    :try_start_1
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    new-instance v4, Lcom/e39/ak/e39ibus/app/r1/b/h;

    invoke-direct {v4, v0}, Lcom/e39/ak/e39ibus/app/r1/b/h;-><init>([I)V

    iput-object v4, v3, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    .line 15
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->y0:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/e39/ak/e39ibus/app/r1/b/h;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lcom/e39/ak/e39ibus/app/r1/b/h;->k:Ljava/lang/String;

    .line 16
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->y0:Ljava/lang/String;

    invoke-static {v0, v9}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 17
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/r1/b/h;->k:Ljava/lang/String;

    iput-object v4, v3, Lcom/e39/ak/e39ibus/app/b1/c;->e:Ljava/lang/String;

    .line 18
    iget v0, v0, Lcom/e39/ak/e39ibus/app/r1/b/h;->a:I

    iput v0, v3, Lcom/e39/ak/e39ibus/app/b1/c;->f:I

    goto :goto_1

    .line 19
    :cond_4
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->y0:Ljava/lang/String;

    invoke-static {v0, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 20
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v0, v0, Lcom/e39/ak/e39ibus/app/r1/b/h;->a:I

    sput v0, Lcom/e39/ak/e39ibus/app/b1/f;->j:I

    goto :goto_1

    .line 21
    :cond_5
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->y0:Ljava/lang/String;

    const-string v3, "PDC"

    invoke-static {v0, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 22
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v0, v0, Lcom/e39/ak/e39ibus/app/r1/b/h;->a:I

    sput v0, Lcom/e39/ak/e39ibus/app/m2;->c:I

    .line 23
    :cond_6
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {v3, v14}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/r1/b/h;->k:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\nBI: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v3, v5, [I

    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v4, v4, Lcom/e39/ak/e39ibus/app/r1/b/h;->c:I

    const/4 v7, 0x0

    aput v4, v3, v7

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v3, v5, [I

    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v4, v4, Lcom/e39/ak/e39ibus/app/r1/b/h;->a:I

    const/4 v7, 0x0

    aput v4, v3, v7

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v3, v5, [I

    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v4, v4, Lcom/e39/ak/e39ibus/app/r1/b/h;->b:I

    const/4 v7, 0x0

    aput v4, v3, v7

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v3, v5, [I

    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v4, v4, Lcom/e39/ak/e39ibus/app/r1/b/h;->i:I

    const/4 v7, 0x0

    aput v4, v3, v7

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v3, v5, [I

    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v4, v4, Lcom/e39/ak/e39ibus/app/r1/b/h;->h:I

    const/4 v7, 0x0

    aput v4, v3, v7

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v3, v5, [I

    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v4, v4, Lcom/e39/ak/e39ibus/app/r1/b/h;->d:I

    const/4 v7, 0x0

    aput v4, v3, v7

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v3, v5, [I

    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v4, v4, Lcom/e39/ak/e39ibus/app/r1/b/h;->e:I

    const/4 v7, 0x0

    aput v4, v3, v7

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/r1/b/h;->f:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    const v4, 0x7f120368

    invoke-virtual {v3, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/r1/b/h;->j:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 24
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/c1;->s1:Landroid/widget/TextView;

    invoke-virtual {v3, v4, v0}, Lcom/e39/ak/e39ibus/app/c1;->p2(Landroid/widget/TextView;Ljava/lang/String;)V

    const-string v3, "LCM ident"

    .line 25
    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x0

    .line 26
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/i1;->b:Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto/16 :goto_3

    :catch_1
    nop

    goto/16 :goto_3

    :cond_7
    const-string v4, "IDENT_NAMES"

    .line 27
    invoke-virtual {v2, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_13

    const/4 v4, 0x0

    .line 28
    sput-boolean v4, Lcom/e39/ak/e39ibus/app/i1;->b:Z

    .line 29
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    new-instance v7, Lcom/e39/ak/e39ibus/app/r1/b/h;

    invoke-direct {v7}, Lcom/e39/ak/e39ibus/app/r1/b/h;-><init>()V

    iput-object v7, v4, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    .line 30
    :try_start_2
    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v4

    const/16 v7, 0x10

    if-eqz v4, :cond_8

    .line 31
    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, v4, Lcom/e39/ak/e39ibus/app/r1/b/h;->a:I

    .line 32
    :cond_8
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 33
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    invoke-virtual {v2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, v3, Lcom/e39/ak/e39ibus/app/r1/b/h;->c:I

    :cond_9
    const-string v0, "ID_DIAG_INDEX"

    .line 34
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 35
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    const-string v3, "ID_DIAG_INDEX"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lcom/e39/ak/e39ibus/app/r1/b/h;->b:I

    :cond_a
    const-string v0, "ID_SW_NR"

    .line 36
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 37
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    const-string v3, "ID_SW_NR"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lcom/e39/ak/e39ibus/app/r1/b/h;->i:I

    :cond_b
    const-string v0, "ID_HW_NR"

    .line 38
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 39
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    const-string v3, "ID_HW_NR"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lcom/e39/ak/e39ibus/app/r1/b/h;->h:I

    :cond_c
    const-string v0, "ID_DATUM_KW"

    .line 40
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 41
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    const-string v3, "ID_DATUM_KW"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/e39/ak/e39ibus/app/r1/b/h;->d:I

    :cond_d
    const-string v0, "ID_DATUM_JAHR"

    .line 42
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 43
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    const-string v3, "ID_DATUM_JAHR"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/e39/ak/e39ibus/app/r1/b/h;->e:I

    :cond_e
    const-string v0, "ID_LIEF_NR"

    .line 44
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 45
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    const-string v3, "ID_LIEF_NR"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/e39/ak/e39ibus/app/r1/b/h;->g:I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    .line 46
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_f
    :goto_2
    const-string v0, "ID_LIEF_TEXT"

    .line 47
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_10

    .line 48
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    invoke-virtual {v2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lcom/e39/ak/e39ibus/app/r1/b/h;->f:Ljava/lang/String;

    :cond_10
    const-string v0, "ID_BMW_NR"

    .line 49
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_11

    .line 50
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    invoke-virtual {v2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lcom/e39/ak/e39ibus/app/r1/b/h;->j:Ljava/lang/String;

    :cond_11
    const-string v0, "VARIANTE"

    .line 51
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_12

    .line 52
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    invoke-virtual {v2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lcom/e39/ak/e39ibus/app/r1/b/h;->k:Ljava/lang/String;

    .line 53
    :cond_12
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/c1;->s1:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {v7, v14}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/r1/b/h;->k:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\n BI: "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v7, v5, [I

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v8, v8, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v8, v8, Lcom/e39/ak/e39ibus/app/r1/b/h;->c:I

    const/4 v9, 0x0

    aput v8, v7, v9

    invoke-static {v7}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v7, v5, [I

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v8, v8, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v8, v8, Lcom/e39/ak/e39ibus/app/r1/b/h;->a:I

    aput v8, v7, v9

    invoke-static {v7}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v7, v5, [I

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v8, v8, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v8, v8, Lcom/e39/ak/e39ibus/app/r1/b/h;->b:I

    aput v8, v7, v9

    invoke-static {v7}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v7, v5, [I

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v8, v8, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v8, v8, Lcom/e39/ak/e39ibus/app/r1/b/h;->i:I

    aput v8, v7, v9

    invoke-static {v7}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v7, v5, [I

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v8, v8, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v8, v8, Lcom/e39/ak/e39ibus/app/r1/b/h;->h:I

    aput v8, v7, v9

    invoke-static {v7}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v7, v7, Lcom/e39/ak/e39ibus/app/r1/b/h;->d:I

    invoke-static {v7}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "/"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v7, v7, Lcom/e39/ak/e39ibus/app/r1/b/h;->e:I

    invoke-static {v7}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/r1/b/h;->f:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    const v7, 0x7f120368

    invoke-virtual {v6, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/c1;->r0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget-object v6, v6, Lcom/e39/ak/e39ibus/app/r1/b/h;->j:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/e39/ak/e39ibus/app/c1;->p2(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 54
    :cond_13
    :goto_3
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lcom/e39/ak/e39ibus/app/c1;->h0:Ljava/lang/String;

    invoke-static {v0, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v3, 0x2

    const/4 v4, 0x4

    const v6, 0x7f120394

    if-eqz v0, :cond_16

    .line 55
    sget-object v0, Lcom/e39/ak/e39ibus/app/c1;->j0:Ljava/lang/String;

    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 56
    :try_start_3
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/c1;->c0:Z

    if-eqz v0, :cond_16

    const/4 v7, 0x0

    .line 57
    sput-boolean v7, Lcom/e39/ak/e39ibus/app/c1;->c0:Z

    .line 58
    sget-object v0, Lcom/e39/ak/e39ibus/app/c1;->j0:Ljava/lang/String;

    invoke-virtual {v2, v0}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v0

    .line 59
    aget v7, v0, v4

    if-nez v7, :cond_14

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v7, v7, Lcom/e39/ak/e39ibus/app/b1/c;->f:I

    const/16 v8, 0x31

    if-lt v7, v8, :cond_15

    :cond_14
    aget v0, v0, v4

    if-ne v0, v3, :cond_16

    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v0, v0, Lcom/e39/ak/e39ibus/app/b1/c;->f:I

    const/16 v7, 0x31

    if-lt v0, v7, :cond_16

    .line 60
    :cond_15
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    sget-object v7, Lcom/e39/ak/e39ibus/app/c1;->j0:Ljava/lang/String;

    invoke-virtual {v2, v7}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/e39/ak/e39ibus/app/b1/c;->f([I)V

    .line 61
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/c1;->t1:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v7, v8}, Lcom/e39/ak/e39ibus/app/c1;->p2(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 62
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    invoke-virtual {v0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Lcom/e39/ak/e39ibus/app/b1/c;->a(Ljava/lang/String;)V

    .line 63
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v8, v7, Lcom/e39/ak/e39ibus/app/c1;->s0:Ljava/lang/String;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v7, v7, Lcom/e39/ak/e39ibus/app/b1/c;->f:I

    invoke-interface {v0, v8, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 64
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/c1;->g2()V

    .line 65
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/c1;->f2()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_4

    :catch_3
    move-exception v0

    .line 66
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 67
    :cond_16
    :goto_4
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    sget-object v7, Lcom/e39/ak/e39ibus/app/c1;->n0:Ljava/lang/String;

    invoke-static {v0, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 68
    sget-object v0, Lcom/e39/ak/e39ibus/app/c1;->p0:Ljava/lang/String;

    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 69
    sget-object v0, Lcom/e39/ak/e39ibus/app/c1;->p0:Ljava/lang/String;

    invoke-virtual {v2, v0}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v0

    .line 70
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/c1;->w0:Lcom/e39/ak/e39ibus/app/m2;

    invoke-virtual {v7, v0}, Lcom/e39/ak/e39ibus/app/m2;->d([I)I

    .line 71
    :try_start_4
    sget v7, Lcom/e39/ak/e39ibus/app/m2;->c:I

    if-lt v7, v5, :cond_17

    const/4 v8, 0x3

    if-gt v7, v8, :cond_17

    aget v0, v0, v4

    if-nez v0, :cond_17

    .line 72
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/c1;->l2()V

    .line 73
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/c1;->v1:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v7, v8}, Lcom/e39/ak/e39ibus/app/c1;->p2(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 74
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/c1;->w0:Lcom/e39/ak/e39ibus/app/m2;

    invoke-virtual {v0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Lcom/e39/ak/e39ibus/app/m2;->a(Ljava/lang/String;)V

    .line 75
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/c1;->k2()V

    .line 76
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->j1:Landroid/widget/Button;

    const/4 v7, 0x0

    invoke-virtual {v0, v7}, Landroid/widget/Button;->setVisibility(I)V
    :try_end_4
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_5

    :catch_4
    move-exception v0

    .line 77
    invoke-virtual {v0}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 78
    :cond_17
    :goto_5
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    sget-object v7, Lcom/e39/ak/e39ibus/app/c1;->k0:Ljava/lang/String;

    invoke-static {v0, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 79
    sget-object v0, Lcom/e39/ak/e39ibus/app/c1;->m0:Ljava/lang/String;

    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 80
    :try_start_5
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/c1;->d0:Z

    if-eqz v0, :cond_18

    const/4 v7, 0x0

    .line 81
    sput-boolean v7, Lcom/e39/ak/e39ibus/app/c1;->d0:Z

    .line 82
    sget-object v0, Lcom/e39/ak/e39ibus/app/c1;->m0:Ljava/lang/String;

    invoke-virtual {v2, v0}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    .line 83
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->x0:Lcom/e39/ak/e39ibus/app/b1/b;

    sget-object v7, Lcom/e39/ak/e39ibus/app/c1;->m0:Ljava/lang/String;

    invoke-virtual {v2, v7}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/e39/ak/e39ibus/app/b1/b;->d([I)Lcom/e39/ak/e39ibus/app/b1/d;

    .line 84
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/c1;->t1:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v7, v8}, Lcom/e39/ak/e39ibus/app/c1;->p2(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 85
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/c1;->x0:Lcom/e39/ak/e39ibus/app/b1/b;

    invoke-virtual {v0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Lcom/e39/ak/e39ibus/app/b1/b;->a(Ljava/lang/String;)V

    .line 86
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->t0:Landroid/view/View;

    const v7, 0x7f09015f

    invoke-virtual {v0, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableLayout;

    .line 87
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v7, "CodingData received"

    invoke-virtual {v0, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    goto :goto_6

    :catch_5
    move-exception v0

    .line 88
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 89
    :cond_18
    :goto_6
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    sget-object v7, Lcom/e39/ak/e39ibus/app/c1;->e0:Ljava/lang/String;

    invoke-static {v0, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 90
    sget-object v0, Lcom/e39/ak/e39ibus/app/c1;->f0:Ljava/lang/String;

    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 91
    sget-object v0, Lcom/e39/ak/e39ibus/app/c1;->f0:Ljava/lang/String;

    invoke-virtual {v2, v0}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v0

    .line 92
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/c1;->v0:Lcom/e39/ak/e39ibus/app/b1/f;

    invoke-virtual {v2, v0}, Lcom/e39/ak/e39ibus/app/b1/f;->f([I)I

    .line 93
    :try_start_6
    sget v2, Lcom/e39/ak/e39ibus/app/b1/f;->j:I

    if-ne v2, v5, :cond_19

    aget v2, v0, v4

    const/16 v4, 0x53

    if-ne v2, v4, :cond_19

    .line 94
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/c1;->c2()V

    .line 95
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v4, v2, Lcom/e39/ak/e39ibus/app/c1;->u1:Landroid/widget/TextView;

    invoke-virtual {v2, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/e39/ak/e39ibus/app/c1;->p2(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 96
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v4, v2, Lcom/e39/ak/e39ibus/app/c1;->v0:Lcom/e39/ak/e39ibus/app/b1/f;

    invoke-virtual {v2, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Lcom/e39/ak/e39ibus/app/b1/f;->a(Ljava/lang/String;)V

    .line 97
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/c1;->b2()V

    .line 98
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/c1;->j1:Landroid/widget/Button;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setVisibility(I)V

    .line 99
    :cond_19
    sget v2, Lcom/e39/ak/e39ibus/app/b1/f;->j:I

    if-ne v2, v3, :cond_1b

    .line 100
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/c1;->n1:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {v2}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 101
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/c1;->v0:Lcom/e39/ak/e39ibus/app/b1/f;

    invoke-virtual {v2, v0}, Lcom/e39/ak/e39ibus/app/b1/f;->i([I)Lcom/e39/ak/e39ibus/app/b1/d;

    .line 102
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/c1;->v0:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-boolean v3, v2, Lcom/e39/ak/e39ibus/app/b1/f;->z:Z

    if-eqz v3, :cond_1b

    const/4 v3, 0x0

    .line 103
    iput-boolean v3, v2, Lcom/e39/ak/e39ibus/app/b1/f;->z:Z

    .line 104
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/c1;->u1:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/e39/ak/e39ibus/app/c1;->p2(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 105
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/c1;->v0:Lcom/e39/ak/e39ibus/app/b1/f;

    invoke-virtual {v0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/e39/ak/e39ibus/app/b1/f;->a(Ljava/lang/String;)V

    .line 106
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->t0:Landroid/view/View;

    const v2, 0x7f09015f

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableLayout;

    .line 107
    new-instance v2, Landroid/widget/TableRow;

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 108
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Coding Block size "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/c1;->v0:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/b1/f;->y:Lcom/e39/ak/e39ibus/app/b1/d;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/b1/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 109
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/e39/ak/e39ibus/app/c1$a$a;

    invoke-direct {v3, v1, v0}, Lcom/e39/ak/e39ibus/app/c1$a$a;-><init>(Lcom/e39/ak/e39ibus/app/c1$a;Landroid/widget/TableLayout;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 110
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    goto :goto_7

    .line 111
    :cond_1a
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/c1;->u1:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/e39/ak/e39ibus/app/c1;->p2(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 112
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/c1;->v0:Lcom/e39/ak/e39ibus/app/b1/f;

    invoke-virtual {v0, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/e39/ak/e39ibus/app/b1/f;->a(Ljava/lang/String;)V

    .line 113
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/c1;->b2()V

    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/c1;->c2()V

    .line 114
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/c1$a;->a:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->j1:Landroid/widget/Button;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_6

    goto :goto_7

    :catch_6
    move-exception v0

    .line 115
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1b
    :goto_7
    const/4 v2, 0x0

    .line 116
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->I1:Z

    :cond_1c
    return-void
.end method

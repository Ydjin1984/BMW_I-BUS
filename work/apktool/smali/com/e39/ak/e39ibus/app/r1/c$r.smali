.class Lcom/e39/ak/e39ibus/app/r1/c$r;
.super Landroid/content/BroadcastReceiver;
.source "FaultMemory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/r1/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/r1/c;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/r1/c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 28

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    const-string v0, "ID_COD_INDEX"

    .line 1
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    const-string v4, "IBUS_IDENTITY"

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "VARIANTE"

    const v5, 0x7f12000a

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v3, :cond_11

    const-string v3, "IDENT_MESSAGE"

    .line 2
    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 3
    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/r1/c;->B0:Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {v3, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto/16 :goto_3

    :cond_0
    const-string v3, "IDENT_DATA"

    .line 5
    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v8

    const-string v9, ":"

    const/4 v10, 0x2

    if-eqz v8, :cond_2

    .line 6
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c;->s0:Landroid/widget/Button;

    invoke-virtual {v0, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 7
    invoke-virtual {v2, v3}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v0

    .line 8
    :try_start_0
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    new-instance v8, Lcom/e39/ak/e39ibus/app/r1/b/h;

    invoke-direct {v8, v0}, Lcom/e39/ak/e39ibus/app/r1/b/h;-><init>([I)V

    iput-object v8, v3, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    .line 9
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c;->p0:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/e39/ak/e39ibus/app/r1/b/h;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lcom/e39/ak/e39ibus/app/r1/b/h;->k:Ljava/lang/String;

    .line 10
    sput-boolean v7, Lcom/e39/ak/e39ibus/app/i1;->b:Z

    .line 11
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/r1/c;->p0:Ljava/lang/String;

    invoke-virtual {v0, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 12
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c;->y0:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->removeAllViews()V

    .line 13
    new-instance v0, Landroid/widget/TableLayout;

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/widget/TableLayout;-><init>(Landroid/content/Context;)V

    .line 14
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-array v8, v10, [Ljava/lang/String;

    .line 15
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    const v13, 0x7f1200f6

    invoke-virtual {v12, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v7

    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/r1/b/h;->k:Ljava/lang/String;

    aput-object v11, v8, v6

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array v8, v10, [Ljava/lang/String;

    .line 16
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    const v13, 0x7f120368

    invoke-virtual {v12, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v7

    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/r1/b/h;->j:Ljava/lang/String;

    aput-object v11, v8, v6

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array v8, v10, [Ljava/lang/String;

    .line 17
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    const v13, 0x7f1203f7

    invoke-virtual {v12, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v7

    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/r1/b/h;->f:Ljava/lang/String;

    aput-object v11, v8, v6

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array v8, v10, [Ljava/lang/String;

    .line 18
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    const v13, 0x7f1202e5

    invoke-virtual {v12, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v7

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    new-array v12, v6, [I

    iget-object v13, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v13, v13, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v13, v13, Lcom/e39/ak/e39ibus/app/r1/b/h;->d:I

    aput v13, v12, v7

    invoke-static {v12}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "/"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v12, v6, [I

    iget-object v13, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v13, v13, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v13, v13, Lcom/e39/ak/e39ibus/app/r1/b/h;->e:I

    aput v13, v12, v7

    invoke-static {v12}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v6

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array v8, v10, [Ljava/lang/String;

    .line 19
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    const v13, 0x7f120046

    invoke-virtual {v12, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v7

    new-array v11, v6, [I

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v12, v12, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v12, v12, Lcom/e39/ak/e39ibus/app/r1/b/h;->c:I

    aput v12, v11, v7

    invoke-static {v11}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v6

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array v8, v10, [Ljava/lang/String;

    .line 20
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    const v13, 0x7f12007a

    invoke-virtual {v12, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v7

    new-array v11, v6, [I

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v12, v12, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v12, v12, Lcom/e39/ak/e39ibus/app/r1/b/h;->a:I

    aput v12, v11, v7

    invoke-static {v11}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v6

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array v8, v10, [Ljava/lang/String;

    .line 21
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    const v13, 0x7f1200e4

    invoke-virtual {v12, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v7

    new-array v11, v6, [I

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v12, v12, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v12, v12, Lcom/e39/ak/e39ibus/app/r1/b/h;->b:I

    aput v12, v11, v7

    invoke-static {v11}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v6

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array v8, v10, [Ljava/lang/String;

    .line 22
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    const v13, 0x7f1203d6

    invoke-virtual {v12, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v7

    new-array v11, v6, [I

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v12, v12, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v12, v12, Lcom/e39/ak/e39ibus/app/r1/b/h;->i:I

    aput v12, v11, v7

    invoke-static {v11}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v6

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array v8, v10, [Ljava/lang/String;

    .line 23
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    const v12, 0x7f120148

    invoke-virtual {v11, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, v7

    new-array v9, v6, [I

    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v10, v10, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v10, v10, Lcom/e39/ak/e39ibus/app/r1/b/h;->h:I

    aput v10, v9, v7

    invoke-static {v9}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, v6

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 24
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/String;

    .line 25
    new-instance v9, Landroid/widget/TableRow;

    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v10}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 26
    new-instance v10, Landroid/widget/TextView;

    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v11}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v10, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 27
    new-instance v11, Landroid/widget/TextView;

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v12}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v12

    invoke-direct {v11, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const v12, 0x800005

    .line 28
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 29
    aget-object v12, v8, v7

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 30
    aget-object v8, v8, v6

    invoke-virtual {v11, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 31
    invoke-virtual {v9, v10}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 32
    invoke-virtual {v9, v11}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 33
    invoke-virtual {v0, v9}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 34
    :cond_1
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/r1/c;->y0:Landroid/widget/ScrollView;

    invoke-virtual {v3, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_3

    :catch_0
    nop

    goto/16 :goto_3

    :cond_2
    const-string v3, "IDENT_ECU_LIST"

    .line 35
    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 36
    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 37
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v3, v0}, Lcom/e39/ak/e39ibus/app/r1/c;->a2([Ljava/lang/String;)V

    .line 38
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-static {v3, v0}, Lcom/e39/ak/e39ibus/app/r1/c;->U1(Lcom/e39/ak/e39ibus/app/r1/c;[Ljava/lang/String;)V

    goto/16 :goto_3

    :cond_3
    const-string v3, "IDENT_NAMES"

    .line 39
    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_11

    .line 40
    sput-boolean v7, Lcom/e39/ak/e39ibus/app/i1;->b:Z

    .line 41
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    new-instance v8, Lcom/e39/ak/e39ibus/app/r1/b/h;

    invoke-direct {v8}, Lcom/e39/ak/e39ibus/app/r1/b/h;-><init>()V

    iput-object v8, v3, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    .line 42
    :try_start_1
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    const/16 v8, 0x10

    if-eqz v3, :cond_4

    .line 43
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    invoke-virtual {v2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, v3, Lcom/e39/ak/e39ibus/app/r1/b/h;->a:I

    :cond_4
    const-string v0, "ID_BUS_INDEX"

    .line 44
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 45
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    const-string v3, "ID_BUS_INDEX"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lcom/e39/ak/e39ibus/app/r1/b/h;->c:I

    :cond_5
    const-string v0, "ID_DIAG_INDEX"

    .line 46
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 47
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    const-string v3, "ID_DIAG_INDEX"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lcom/e39/ak/e39ibus/app/r1/b/h;->b:I

    :cond_6
    const-string v0, "ID_SW_NR"

    .line 48
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 49
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    const-string v3, "ID_SW_NR"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lcom/e39/ak/e39ibus/app/r1/b/h;->i:I

    :cond_7
    const-string v0, "ID_HW_NR"

    .line 50
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 51
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    const-string v3, "ID_HW_NR"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lcom/e39/ak/e39ibus/app/r1/b/h;->h:I

    :cond_8
    const-string v0, "ID_DATUM_KW"

    .line 52
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 53
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    const-string v3, "ID_DATUM_KW"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lcom/e39/ak/e39ibus/app/r1/b/h;->d:I

    :cond_9
    const-string v0, "ID_DATUM_JAHR"

    .line 54
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 55
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    const-string v3, "ID_DATUM_JAHR"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lcom/e39/ak/e39ibus/app/r1/b/h;->e:I

    :cond_a
    const-string v0, "ID_LIEF_NR"

    .line 56
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 57
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    const-string v3, "ID_LIEF_NR"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/e39/ak/e39ibus/app/r1/b/h;->g:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 58
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_b
    :goto_1
    const-string v0, "ID_LIEF_TEXT"

    .line 59
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 60
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    invoke-virtual {v2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lcom/e39/ak/e39ibus/app/r1/b/h;->f:Ljava/lang/String;

    :cond_c
    const-string v0, "ID_BMW_NR"

    .line 61
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 62
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    const-string v3, "ID_BMW_NR"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/e39/ak/e39ibus/app/r1/b/h;->j:Ljava/lang/String;

    .line 63
    :cond_d
    invoke-virtual {v2, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 64
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    invoke-virtual {v2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/e39/ak/e39ibus/app/r1/b/h;->k:Ljava/lang/String;

    .line 65
    :cond_e
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/r1/c;->p0:Ljava/lang/String;

    invoke-virtual {v0, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    .line 66
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c;->y0:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->removeAllViews()V

    .line 67
    new-instance v0, Landroid/widget/TableLayout;

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/widget/TableLayout;-><init>(Landroid/content/Context;)V

    .line 68
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-array v8, v10, [Ljava/lang/String;

    .line 69
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    const v13, 0x7f1200f6

    invoke-virtual {v12, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v7

    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/r1/b/h;->k:Ljava/lang/String;

    aput-object v11, v8, v6

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array v8, v10, [Ljava/lang/String;

    .line 70
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    const v13, 0x7f120368

    invoke-virtual {v12, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v7

    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/r1/b/h;->j:Ljava/lang/String;

    aput-object v11, v8, v6

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array v8, v10, [Ljava/lang/String;

    .line 71
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    const v13, 0x7f1203f7

    invoke-virtual {v12, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v7

    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget-object v11, v11, Lcom/e39/ak/e39ibus/app/r1/b/h;->f:Ljava/lang/String;

    aput-object v11, v8, v6

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array v8, v10, [Ljava/lang/String;

    .line 72
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    const v13, 0x7f1202e5

    invoke-virtual {v12, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v7

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    new-array v12, v6, [I

    iget-object v13, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v13, v13, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v13, v13, Lcom/e39/ak/e39ibus/app/r1/b/h;->d:I

    aput v13, v12, v7

    invoke-static {v12}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "/"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v12, v6, [I

    iget-object v13, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v13, v13, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v13, v13, Lcom/e39/ak/e39ibus/app/r1/b/h;->e:I

    aput v13, v12, v7

    invoke-static {v12}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v6

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array v8, v10, [Ljava/lang/String;

    .line 73
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    const v13, 0x7f120046

    invoke-virtual {v12, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v7

    new-array v11, v6, [I

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v12, v12, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v12, v12, Lcom/e39/ak/e39ibus/app/r1/b/h;->c:I

    aput v12, v11, v7

    invoke-static {v11}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v6

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array v8, v10, [Ljava/lang/String;

    .line 74
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    const v13, 0x7f12007a

    invoke-virtual {v12, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v7

    new-array v11, v6, [I

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v12, v12, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v12, v12, Lcom/e39/ak/e39ibus/app/r1/b/h;->a:I

    aput v12, v11, v7

    invoke-static {v11}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v6

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array v8, v10, [Ljava/lang/String;

    .line 75
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    const v13, 0x7f1200e4

    invoke-virtual {v12, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v7

    new-array v11, v6, [I

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v12, v12, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v12, v12, Lcom/e39/ak/e39ibus/app/r1/b/h;->b:I

    aput v12, v11, v7

    invoke-static {v11}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v6

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array v8, v10, [Ljava/lang/String;

    .line 76
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    const v13, 0x7f1203d6

    invoke-virtual {v12, v13}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v7

    new-array v11, v6, [I

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v12, v12, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v12, v12, Lcom/e39/ak/e39ibus/app/r1/b/h;->i:I

    aput v12, v11, v7

    invoke-static {v11}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v8, v6

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-array v8, v10, [Ljava/lang/String;

    .line 77
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    const v12, 0x7f120148

    invoke-virtual {v11, v12}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, v7

    new-array v9, v6, [I

    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v10, v10, Lcom/e39/ak/e39ibus/app/r1/c;->C0:Lcom/e39/ak/e39ibus/app/r1/b/h;

    iget v10, v10, Lcom/e39/ak/e39ibus/app/r1/b/h;->h:I

    aput v10, v9, v7

    invoke-static {v9}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, v6

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 78
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/String;

    .line 79
    new-instance v9, Landroid/widget/TableRow;

    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v10}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 80
    new-instance v10, Landroid/widget/TextView;

    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v11}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v10, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 81
    new-instance v11, Landroid/widget/TextView;

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v12}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v12

    invoke-direct {v11, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const v12, 0x800005

    .line 82
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 83
    aget-object v12, v8, v7

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 84
    aget-object v8, v8, v6

    invoke-virtual {v11, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 85
    invoke-virtual {v9, v10}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 86
    invoke-virtual {v9, v11}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 87
    invoke-virtual {v0, v9}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    goto :goto_2

    .line 88
    :cond_f
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/r1/c;->y0:Landroid/widget/ScrollView;

    invoke-virtual {v3, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 89
    :cond_10
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c;->s0:Landroid/widget/Button;

    invoke-virtual {v0, v7}, Landroid/widget/Button;->setVisibility(I)V

    .line 90
    :cond_11
    :goto_3
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v3, "IBUS_FAULTS"

    invoke-static {v0, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f

    const-string v0, "FAULT_DELETED"

    .line 91
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 92
    sput-boolean v6, Lcom/e39/ak/e39ibus/app/r1/c;->l0:Z

    .line 93
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/r1/c;->f0:Z

    if-eqz v0, :cond_2f

    .line 94
    new-instance v0, Landroid/widget/TableLayout;

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/widget/TableLayout;-><init>(Landroid/content/Context;)V

    .line 95
    new-instance v3, Landroid/widget/TableRow;

    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v6}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v3, v6}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 96
    new-instance v6, Landroid/widget/TextView;

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v8}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v6, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 97
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x17

    const v10, 0x7f060019

    if-lt v8, v9, :cond_12

    .line 98
    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v8}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v8

    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v9}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v9

    invoke-virtual {v9}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v9

    invoke-virtual {v8, v10, v9}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_4

    .line 99
    :cond_12
    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v8}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8, v10}, Landroid/content/res/Resources;->getColor(I)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_4
    const/high16 v8, 0x41a00000    # 20.0f

    .line 100
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 101
    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    const v9, 0x7f1200e2

    invoke-virtual {v8, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 102
    invoke-virtual {v3, v6}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 103
    invoke-virtual {v0, v3}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    const-string v6, "JOB_STATUS"

    .line 104
    invoke-virtual {v2, v6}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_13

    invoke-virtual {v2, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_13

    .line 105
    new-instance v3, Landroid/widget/TableRow;

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v8}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v3, v8}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 106
    new-instance v8, Landroid/widget/TextView;

    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v10}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v8, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 107
    invoke-virtual {v3, v8}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 108
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 109
    :cond_13
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v4, v2, Lcom/e39/ak/e39ibus/app/r1/c;->p0:Ljava/lang/String;

    invoke-virtual {v2, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/c;->y0:Landroid/widget/ScrollView;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getChildCount()I

    move-result v2

    if-eqz v2, :cond_15

    .line 110
    invoke-virtual {v0}, Landroid/widget/TableLayout;->removeAllViews()V

    .line 111
    invoke-virtual {v0, v3}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    .line 112
    new-instance v2, Landroid/widget/TableRow;

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 113
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 114
    invoke-virtual {v2, v3}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 115
    invoke-virtual {v0, v2, v7}, Landroid/widget/TableLayout;->addView(Landroid/view/View;I)V

    .line 116
    new-instance v2, Landroid/widget/TableRow;

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 117
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 118
    invoke-virtual {v2, v3}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 119
    invoke-virtual {v0, v2, v7}, Landroid/widget/TableLayout;->addView(Landroid/view/View;I)V

    .line 120
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/c;->y0:Landroid/widget/ScrollView;

    invoke-virtual {v2, v7}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TableLayout;

    .line 121
    invoke-virtual {v0}, Landroid/widget/TableLayout;->getChildCount()I

    move-result v3

    new-array v4, v3, [Landroid/widget/TableRow;

    const/4 v5, 0x0

    .line 122
    :goto_5
    invoke-virtual {v0}, Landroid/widget/TableLayout;->getChildCount()I

    move-result v6

    if-ge v5, v6, :cond_14

    .line 123
    invoke-virtual {v0, v5}, Landroid/widget/TableLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TableRow;

    aput-object v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 124
    :cond_14
    invoke-virtual {v0}, Landroid/widget/TableLayout;->removeAllViews()V

    :goto_6
    if-ge v7, v3, :cond_17

    .line 125
    aget-object v0, v4, v7

    invoke-virtual {v2, v0}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_6

    .line 126
    :cond_15
    invoke-virtual {v0, v7}, Landroid/widget/TableLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-eq v2, v3, :cond_16

    .line 127
    invoke-virtual {v0, v3}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    .line 128
    :cond_16
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/r1/c;->y0:Landroid/widget/ScrollView;

    invoke-virtual {v2, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 129
    :cond_17
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/r1/c;->B0:Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {v0, v9}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto/16 :goto_17

    .line 130
    :cond_18
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/r1/c;->c0:Z

    if-eqz v0, :cond_2f

    .line 131
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/r1/c;->m0:Z

    if-eqz v0, :cond_1a

    const-string v0, "ECU_NAME"

    .line 132
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1a

    .line 133
    invoke-virtual {v2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 134
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/r1/c;->q0:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_19

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/r1/c;->p0:Ljava/lang/String;

    invoke-virtual {v3, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_19

    return-void

    .line 135
    :cond_19
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iput-object v0, v3, Lcom/e39/ak/e39ibus/app/r1/c;->q0:Ljava/lang/String;

    :cond_1a
    const-string v0, "FAULT_ERROR"

    .line 136
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1c

    .line 137
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/r1/c;->p0:Ljava/lang/String;

    invoke-virtual {v3, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "\n"

    if-eqz v3, :cond_1b

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/r1/c;->y0:Landroid/widget/ScrollView;

    invoke-virtual {v3}, Landroid/widget/ScrollView;->getChildCount()I

    move-result v3

    if-eqz v3, :cond_1b

    .line 138
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/r1/c;->y0:Landroid/widget/ScrollView;

    invoke-virtual {v3, v7}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TableLayout;

    .line 139
    invoke-virtual {v3, v7}, Landroid/widget/TableLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TableRow;

    .line 140
    invoke-virtual {v3, v7}, Landroid/widget/TableRow;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 141
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 142
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_7

    .line 143
    :cond_1b
    new-instance v3, Landroid/widget/TableLayout;

    iget-object v5, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v5}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v3, v5}, Landroid/widget/TableLayout;-><init>(Landroid/content/Context;)V

    .line 144
    new-instance v5, Landroid/widget/TableRow;

    iget-object v6, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v6}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 145
    new-instance v6, Landroid/widget/TextView;

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-virtual {v7}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 146
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v8, Ljava/lang/String;

    invoke-direct {v8, v0}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 147
    invoke-virtual {v5, v6}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v5}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    .line 148
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c;->y0:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->removeAllViews()V

    .line 149
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/r1/c;->y0:Landroid/widget/ScrollView;

    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 150
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/r1/c;->B0:Lcom/e39/ak/e39ibus/app/e1;

    const v3, 0x7f120392

    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    :goto_7
    return-void

    :cond_1c
    new-array v0, v7, [I

    .line 151
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "FAULTCODE"

    invoke-virtual {v2, v5}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v8

    invoke-static {v8}, Lcom/e39/ak/e39ibus/app/d3/c/a;->b([I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v8, "FaultCode"

    invoke-static {v8, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    .line 153
    invoke-virtual {v3}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_8
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1d

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    :try_start_2
    const-string v10, "Array ExtraIntent"

    .line 154
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " = \""

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 155
    invoke-virtual {v3, v9}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [Ljava/lang/String;

    invoke-static {v12}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "\""

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 156
    invoke-static {v10, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_8

    .line 157
    :catch_2
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " = \""

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, "\""

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "Extra Intent"

    invoke-static {v10, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8

    :cond_1d
    const-string v3, "NUMBER_OF_FAULTCODES"

    .line 158
    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1e

    .line 159
    :try_start_3
    sget-boolean v8, Lcom/e39/ak/e39ibus/app/r1/c;->m0:Z

    if-nez v8, :cond_1e

    .line 160
    invoke-virtual {v2, v3, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v8
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_9

    :catch_3
    :cond_1e
    const/4 v8, 0x0

    .line 161
    :goto_9
    invoke-virtual {v2, v5}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1f

    .line 162
    invoke-virtual {v2, v5}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v0

    :cond_1f
    const-string v5, "FAULTNUMBER"

    .line 163
    invoke-virtual {v2, v5}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_20

    const-string v5, "FAULTNUMBER"

    .line 164
    invoke-virtual {v2, v5, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    .line 165
    sget-boolean v9, Lcom/e39/ak/e39ibus/app/r1/c;->f0:Z

    if-eqz v9, :cond_21

    add-int/lit8 v5, v5, 0x9

    goto :goto_a

    :cond_20
    const/4 v5, 0x0

    .line 166
    :cond_21
    :goto_a
    sget-boolean v9, Lcom/e39/ak/e39ibus/app/r1/c;->m0:Z

    if-eqz v9, :cond_2c

    const-string v9, "FAULT_LOCATIONS"

    invoke-virtual {v2, v9}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_2c

    const-string v9, "FAULT_TYPES"

    invoke-virtual {v2, v9}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_2c

    const-string v0, "FAULT_LOCATIONS"

    .line 167
    invoke-virtual {v2, v0}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    const-string v0, "FAULT_TYPES"

    .line 168
    invoke-virtual {v2, v0}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v19

    const-string v0, "ENVIRONMENTAL_CONDITIONS"

    .line 169
    invoke-virtual {v2, v0}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v20

    const-string v0, "ENVIRONMENTAL_VALUES"

    .line 170
    invoke-virtual {v2, v0}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v21

    const-string v0, "ENVIRONMENTAL_UNITS"

    .line 171
    invoke-virtual {v2, v0}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v22

    const-string v0, "FAULT_CODES"

    .line 172
    invoke-virtual {v2, v0}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_22

    const-string v0, "FAULT_CODES_NO"

    .line 173
    invoke-virtual {v2, v0}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    move-object/from16 v23, v0

    const/16 v24, 0x1

    goto :goto_b

    :cond_22
    move-object/from16 v23, v0

    const/16 v24, 0x0

    .line 174
    :goto_b
    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    const-string v0, "LOGISTIC_COUNTER"

    .line 175
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_23

    const-string v0, "LOGISTIC_COUNTER"

    .line 176
    invoke-virtual {v2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    :cond_23
    const-string v0, "-1"

    :goto_c
    move-object/from16 v25, v0

    const/4 v15, 0x0

    :goto_d
    if-eqz v8, :cond_24

    .line 177
    array-length v0, v8

    goto :goto_e

    :cond_24
    const/4 v0, 0x0

    :goto_e
    if-ge v15, v0, :cond_2d

    .line 178
    aget-object v0, v8, v15

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2b

    new-array v9, v7, [I

    new-array v10, v7, [Ljava/lang/String;

    new-array v11, v7, [Ljava/lang/String;

    new-array v12, v7, [Ljava/lang/String;

    new-array v13, v7, [Ljava/lang/String;

    .line 179
    :try_start_4
    aget-object v0, v23, v15
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_a

    if-eqz v0, :cond_26

    if-eqz v24, :cond_25

    :try_start_5
    new-array v0, v6, [I

    .line 180
    aget-object v14, v23, v15

    invoke-static {v14}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    aput v14, v0, v7

    goto :goto_f

    .line 181
    :cond_25
    aget-object v0, v23, v15

    const-string v14, ""

    invoke-virtual {v0, v4, v14}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->i(Ljava/lang/String;)[I

    move-result-object v0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    :goto_f
    move-object v14, v0

    goto :goto_10

    :catch_4
    move-exception v0

    .line 182
    :try_start_6
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_26
    move-object v14, v9

    .line 183
    :goto_10
    aget-object v0, v19, v15
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_a

    const-string v9, "\r\n"

    if-eqz v0, :cond_27

    .line 184
    :try_start_7
    aget-object v0, v19, v15

    invoke-virtual {v0, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_5

    move-object/from16 v16, v0

    goto :goto_11

    :catch_5
    move-exception v0

    .line 185
    :try_start_8
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_27
    move-object/from16 v16, v10

    .line 186
    :goto_11
    aget-object v0, v20, v15
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_a

    if-eqz v0, :cond_28

    .line 187
    :try_start_9
    aget-object v0, v20, v15

    invoke-virtual {v0, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_6

    move-object/from16 v17, v0

    goto :goto_12

    :catch_6
    move-exception v0

    .line 188
    :try_start_a
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_28
    move-object/from16 v17, v11

    .line 189
    :goto_12
    aget-object v0, v21, v15
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_a

    if-eqz v0, :cond_29

    .line 190
    :try_start_b
    aget-object v0, v21, v15

    invoke-virtual {v0, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_7

    move-object/from16 v18, v0

    goto :goto_13

    :catch_7
    move-exception v0

    .line 191
    :try_start_c
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_29
    move-object/from16 v18, v12

    .line 192
    :goto_13
    aget-object v0, v22, v15
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_a

    if-eqz v0, :cond_2a

    .line 193
    :try_start_d
    aget-object v0, v22, v15

    invoke-virtual {v0, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_8

    goto :goto_14

    :catch_8
    move-exception v0

    .line 194
    :try_start_e
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2a
    move-object v0, v13

    .line 195
    :goto_14
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v13, v9, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    new-instance v12, Lcom/e39/ak/e39ibus/app/r1/b/k;

    aget-object v9, v3, v15

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v26

    aget-object v27, v8, v15
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_a

    move-object v9, v12

    move v11, v5

    move-object v7, v12

    move/from16 v12, v26

    move-object v6, v13

    move-object v13, v14

    move-object/from16 v14, v27

    move/from16 v27, v15

    move-object/from16 v15, v16

    move-object/from16 v16, v17

    move-object/from16 v17, v18

    move-object/from16 v18, v0

    :try_start_f
    invoke-direct/range {v9 .. v18}, Lcom/e39/ak/e39ibus/app/r1/b/k;-><init>(III[ILjava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_9

    goto :goto_16

    :catch_9
    move-exception v0

    goto :goto_15

    :catch_a
    move-exception v0

    move/from16 v27, v15

    .line 196
    :goto_15
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_16

    :cond_2b
    move/from16 v27, v15

    :goto_16
    add-int/lit8 v15, v27, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x0

    goto/16 :goto_d

    :cond_2c
    if-eqz v8, :cond_2d

    .line 197
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/r1/c;->z0:Ljava/util/ArrayList;

    new-instance v4, Lcom/e39/ak/e39ibus/app/r1/b/k;

    invoke-direct {v4, v8, v5, v0}, Lcom/e39/ak/e39ibus/app/r1/b/k;-><init>(II[I)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2d
    const-string v0, "LAST_FAULT"

    .line 198
    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2e

    const/4 v3, 0x1

    .line 199
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/r1/c;->l0:Z

    const/4 v3, 0x0

    .line 200
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/r1/c;->c0:Z

    .line 201
    :cond_2e
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/r1/c;->f0:Z

    if-eqz v0, :cond_2f

    const-string v0, "LAST_FAULT"

    invoke-virtual {v2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 202
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/r1/c$r;->a:Lcom/e39/ak/e39ibus/app/r1/c;

    invoke-static {v0, v2}, Lcom/e39/ak/e39ibus/app/r1/c;->V1(Lcom/e39/ak/e39ibus/app/r1/c;Landroid/content/Intent;)V

    :cond_2f
    :goto_17
    return-void
.end method

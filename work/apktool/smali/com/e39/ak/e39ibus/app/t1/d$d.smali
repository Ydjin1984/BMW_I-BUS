.class Lcom/e39/ak/e39ibus/app/t1/d$d;
.super Landroid/content/BroadcastReceiver;
.source "V7StatusFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/t1/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/t1/d;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 21

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    .line 1
    :try_start_0
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5ed4a538230125L    # 3.7837630759083694E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    const-wide v2, 0x2d5ed48a38230125L    # 3.7837125138037387E-90

    .line 2
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    const/16 v11, 0x9

    const/16 v12, 0x8

    const/4 v13, 0x7

    const/4 v14, 0x5

    const/4 v15, 0x4

    const/16 v16, 0x3

    const/16 v17, 0x2

    const/16 v3, 0x13

    const/4 v4, 0x1

    const/4 v5, 0x6

    const/4 v6, 0x0

    if-eqz v2, :cond_6

    .line 3
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/d;->s0:Landroid/widget/TableLayout;

    invoke-virtual {v2}, Landroid/widget/TableLayout;->removeAllViews()V

    .line 4
    sput-boolean v6, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    const-wide v18, 0x2d5edb7c38230125L    # 3.7870421220271958E-90

    .line 5
    invoke-static/range {v18 .. v19}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    .line 6
    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v8, v7, Lcom/e39/ak/e39ibus/app/t1/d;->F0:Landroid/os/Bundle;

    if-nez v8, :cond_0

    .line 7
    iput-object v2, v7, Lcom/e39/ak/e39ibus/app/t1/d;->F0:Landroid/os/Bundle;

    goto :goto_1

    .line 8
    :cond_0
    invoke-virtual {v2}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 9
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/t1/d;->F0:Landroid/os/Bundle;

    invoke-virtual {v2, v8}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v20

    invoke-static/range {v20 .. v20}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v8, v10}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 10
    :cond_1
    :goto_1
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/t1/c;->f:Z

    if-eqz v2, :cond_2

    .line 11
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v7, v2, Lcom/e39/ak/e39ibus/app/t1/d;->q0:Landroid/widget/TextView;

    const v8, 0x7f120315

    invoke-virtual {v2, v8}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 12
    :cond_2
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/d;->F0:Landroid/os/Bundle;

    const-wide v7, 0x2d5edb7638230125L    # 3.7870308860039445E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v8, v8, Lcom/e39/ak/e39ibus/app/t1/d;->A0:Landroid/content/SharedPreferences;

    const-wide v9, 0x2d5edb6238230125L    # 3.786993432593107E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    invoke-virtual {v2, v7, v8}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 13
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/d;->F0:Landroid/os/Bundle;

    const-wide v7, 0x2d5edb5238230125L    # 3.786963469864437E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v8, v8, Lcom/e39/ak/e39ibus/app/t1/d;->A0:Landroid/content/SharedPreferences;

    const-wide v9, 0x2d5edb3f38230125L    # 3.7869278891241413E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    invoke-virtual {v2, v7, v8}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    new-array v2, v3, [Ljava/lang/String;

    const-wide v7, 0x2d5edb2f38230125L    # 3.7868979263954712E-90

    .line 14
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v2, v6

    const-wide v7, 0x2d5edb2338230125L    # 3.7868754543489687E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v2, v4

    const-wide v7, 0x2d5edb1438230125L    # 3.7868473642908406E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v2, v17

    const-wide v7, 0x2d5edb0838230125L    # 3.786824892244338E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v2, v16

    const-wide v7, 0x2d5edbfe38230125L    # 3.7872855691976398E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v2, v15

    const-wide v7, 0x2d5edbe938230125L    # 3.7872462431162603E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v2, v14

    const-wide v7, 0x2d5edbdd38230125L    # 3.787223771069758E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v2, v5

    const-wide v7, 0x2d5edbce38230125L    # 3.7871956810116297E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v2, v13

    const-wide v7, 0x2d5edbba38230125L    # 3.787158227600792E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v2, v12

    const-wide v7, 0x2d5edba738230125L    # 3.7871226468604965E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v2, v11

    const-wide v7, 0x2d5edb9038230125L    # 3.7870795754380333E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0xa

    aput-object v7, v2, v8

    const-wide v7, 0x2d5eda7f38230125L    # 3.786568336380101E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0xb

    aput-object v7, v2, v8

    const-wide v7, 0x2d5eda6b38230125L    # 3.7865308829692634E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0xc

    aput-object v7, v2, v8

    const-wide v7, 0x2d5eda5538230125L    # 3.786489684217342E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0xd

    aput-object v7, v2, v8

    const-wide v7, 0x2d5eda4f38230125L    # 3.786478448194091E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0xe

    aput-object v7, v2, v8

    const-wide v7, 0x2d5eda4138230125L    # 3.7864522308065045E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0xf

    aput-object v7, v2, v8

    const-wide v7, 0x2d5eda3b38230125L    # 3.7864409947832533E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x10

    aput-object v7, v2, v8

    const-wide v7, 0x2d5eda2d38230125L    # 3.786414777395667E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x11

    aput-object v7, v2, v8

    const/16 v7, 0x12

    const-wide v8, 0x2d5eda1e38230125L    # 3.786386687337539E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v2, v7

    new-array v7, v3, [Landroid/widget/TableRow;

    .line 15
    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v8, v8, Lcom/e39/ak/e39ibus/app/t1/d;->F0:Landroid/os/Bundle;

    invoke-virtual {v8}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 16
    new-instance v10, Landroid/widget/TableRow;

    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v11}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v10, v11}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 17
    new-instance v11, Landroid/widget/TextView;

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v12}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v12

    invoke-direct {v11, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 18
    new-instance v12, Landroid/widget/TextView;

    iget-object v13, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v13}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v13

    invoke-direct {v12, v13}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 19
    invoke-virtual {v11, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 20
    iget-object v13, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget v13, v13, Lcom/e39/ak/e39ibus/app/t1/d;->r0:I

    int-to-float v13, v13

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 21
    iget-object v13, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v13, v13, Lcom/e39/ak/e39ibus/app/t1/d;->F0:Landroid/os/Bundle;

    invoke-virtual {v13, v9}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 22
    iget-object v13, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget v13, v13, Lcom/e39/ak/e39ibus/app/t1/d;->r0:I

    int-to-float v13, v13

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 23
    invoke-virtual {v12, v5}, Landroid/widget/TextView;->setTextAlignment(I)V

    const/16 v13, 0x14

    .line 24
    invoke-virtual {v12, v13, v6, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 25
    invoke-virtual {v10, v11}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 26
    invoke-virtual {v10, v12}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    const/4 v11, 0x0

    :goto_3
    if-ge v11, v3, :cond_4

    .line 27
    aget-object v12, v2, v11

    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_3

    .line 28
    aput-object v10, v7, v11

    goto :goto_4

    :cond_3
    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    :cond_4
    :goto_4
    const/16 v11, 0x9

    const/16 v12, 0x8

    const/4 v13, 0x7

    goto :goto_2

    :cond_5
    const/4 v2, 0x0

    :goto_5
    if-ge v2, v3, :cond_6

    .line 29
    aget-object v8, v7, v2

    .line 30
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/t1/d;->s0:Landroid/widget/TableLayout;

    invoke-virtual {v9, v8}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_6
    const-wide v7, 0x2d5eda0a38230125L    # 3.7863492339267013E-90

    .line 31
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 32
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/d;->s0:Landroid/widget/TableLayout;

    invoke-virtual {v2}, Landroid/widget/TableLayout;->removeAllViews()V

    .line 33
    sput-boolean v6, Lcom/e39/ak/e39ibus/app/t1/d;->e0:Z

    const-wide v7, 0x2d5edaf438230125L    # 3.7867874388335005E-90

    .line 34
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    .line 35
    invoke-virtual {v2}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_6
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 36
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/t1/d;->F0:Landroid/os/Bundle;

    invoke-virtual {v2, v8}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v8, v10}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    .line 37
    :cond_7
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/d;->F0:Landroid/os/Bundle;

    const-wide v7, 0x2d5edae638230125L    # 3.7867612214459142E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v8, v8, Lcom/e39/ak/e39ibus/app/t1/d;->A0:Landroid/content/SharedPreferences;

    const-wide v9, 0x2d5edad238230125L    # 3.7867237680350767E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    invoke-virtual {v2, v7, v8}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 38
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/d;->F0:Landroid/os/Bundle;

    const-wide v7, 0x2d5edac238230125L    # 3.7866938053064067E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v8, v8, Lcom/e39/ak/e39ibus/app/t1/d;->A0:Landroid/content/SharedPreferences;

    const-wide v9, 0x2d5edaaf38230125L    # 3.786658224566111E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    invoke-virtual {v2, v7, v8}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    new-array v2, v3, [Ljava/lang/String;

    const-wide v7, 0x2d5eda9f38230125L    # 3.786628261837441E-90

    .line 39
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v2, v6

    const-wide v7, 0x2d5eda9338230125L    # 3.7866057897909385E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v2, v4

    const-wide v7, 0x2d5eda8438230125L    # 3.7865776997328103E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v2, v17

    const-wide v7, 0x2d5ed97838230125L    # 3.7860758240275873E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v2, v16

    const-wide v7, 0x2d5ed96e38230125L    # 3.7860570973221685E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v2, v15

    const-wide v7, 0x2d5ed95938230125L    # 3.786017771240789E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v2, v14

    const-wide v7, 0x2d5ed94d38230125L    # 3.7859952991942866E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v2, v5

    const-wide v7, 0x2d5ed93e38230125L    # 3.7859672091361584E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x7

    aput-object v7, v2, v8

    const-wide v7, 0x2d5ed92a38230125L    # 3.785929755725321E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x8

    aput-object v7, v2, v8

    const-wide v7, 0x2d5ed91738230125L    # 3.7858941749850252E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x9

    aput-object v7, v2, v8

    const-wide v7, 0x2d5ed90038230125L    # 3.785851103562562E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0xa

    aput-object v7, v2, v8

    const-wide v7, 0x2d5ed9ef38230125L    # 3.7862986718220706E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0xb

    aput-object v7, v2, v8

    const-wide v7, 0x2d5ed9db38230125L    # 3.786261218411233E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0xc

    aput-object v7, v2, v8

    const-wide v7, 0x2d5ed9c538230125L    # 3.786220019659312E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0xd

    aput-object v7, v2, v8

    const-wide v7, 0x2d5ed9bf38230125L    # 3.7862087836360606E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0xe

    aput-object v7, v2, v8

    const-wide v7, 0x2d5ed9b138230125L    # 3.7861825662484743E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0xf

    aput-object v7, v2, v8

    const-wide v7, 0x2d5ed9ab38230125L    # 3.786171330225223E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x10

    aput-object v7, v2, v8

    const-wide v7, 0x2d5ed99d38230125L    # 3.7861451128376367E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x11

    aput-object v7, v2, v8

    const/16 v7, 0x12

    const-wide v8, 0x2d5ed98e38230125L    # 3.7861170227795086E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v2, v7

    new-array v7, v3, [Landroid/widget/TableRow;

    .line 40
    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v8, v8, Lcom/e39/ak/e39ibus/app/t1/d;->F0:Landroid/os/Bundle;

    invoke-virtual {v8}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_8
    :goto_7
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_a

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 41
    new-instance v10, Landroid/widget/TableRow;

    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v11}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v10, v11}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 42
    new-instance v11, Landroid/widget/TextView;

    iget-object v12, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v12}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v12

    invoke-direct {v11, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 43
    new-instance v12, Landroid/widget/TextView;

    iget-object v13, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v13}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v13

    invoke-direct {v12, v13}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 44
    invoke-virtual {v11, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 45
    iget-object v13, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget v13, v13, Lcom/e39/ak/e39ibus/app/t1/d;->r0:I

    int-to-float v13, v13

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 46
    iget-object v13, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v13, v13, Lcom/e39/ak/e39ibus/app/t1/d;->F0:Landroid/os/Bundle;

    invoke-virtual {v13, v9}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 47
    iget-object v13, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget v13, v13, Lcom/e39/ak/e39ibus/app/t1/d;->r0:I

    int-to-float v13, v13

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 48
    invoke-virtual {v12, v5}, Landroid/widget/TextView;->setTextAlignment(I)V

    const/16 v13, 0x14

    .line 49
    invoke-virtual {v12, v13, v6, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 50
    invoke-virtual {v10, v11}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 51
    invoke-virtual {v10, v12}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    const/4 v11, 0x0

    :goto_8
    if-ge v11, v3, :cond_8

    .line 52
    aget-object v12, v2, v11

    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_9

    .line 53
    aput-object v10, v7, v11

    goto :goto_7

    :cond_9
    add-int/lit8 v11, v11, 0x1

    goto :goto_8

    :cond_a
    const/4 v2, 0x0

    :goto_9
    if-ge v2, v3, :cond_b

    .line 54
    aget-object v8, v7, v2

    .line 55
    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/t1/d;->s0:Landroid/widget/TableLayout;

    invoke-virtual {v9, v8}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_b
    const-wide v2, 0x2d5ed87a38230125L    # 3.7856001657099506E-90

    .line 56
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 57
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/d;->q0:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v7, 0x2d5ed86f38230125L    # 3.78557956633399E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v7, 0x2d5ed86138230125L    # 3.7855533489464036E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_c
    const-wide v2, 0x2d5ed85a38230125L    # 3.7855402402526105E-90

    .line 58
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 59
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/t1/d;->A0:Landroid/content/SharedPreferences;

    const v7, 0x7f12018a

    invoke-virtual {v2, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 60
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/t1/d;->q0:Landroid/widget/TextView;

    const v7, 0x7f120052

    invoke-virtual {v2, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 61
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/t1/d;->z0:Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {v2, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto/16 :goto_b

    .line 62
    :cond_d
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/t1/d;->A0:Landroid/content/SharedPreferences;

    const v7, 0x7f120189

    invoke-virtual {v2, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 63
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/t1/d;->q0:Landroid/widget/TextView;

    const v7, 0x7f120050

    invoke-virtual {v2, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 64
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/t1/d;->z0:Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {v2, v7}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto :goto_b

    .line 65
    :cond_e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v7, 0x2d5ed84138230125L    # 3.7854934234890636E-90

    .line 66
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v3

    .line 67
    invoke-virtual {v3}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_a
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_f

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 68
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v9, 0x2d5ed82c38230125L    # 3.785454097407684E-90

    .line 69
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    invoke-virtual {v3, v8}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-wide v8, 0x2d5ed82e38230125L    # 3.785457842748768E-90

    .line 71
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a

    .line 72
    :cond_f
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/t1/d;->q0:Landroid/widget/TextView;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_10
    :goto_b
    const-wide v2, 0x2d5ed82838230125L    # 3.7854466067255167E-90

    .line 73
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_11

    const-wide v2, 0x2d5ed82038230125L    # 3.7854316253611816E-90

    .line 74
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    .line 75
    new-instance v3, Landroid/widget/TableRow;

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v7}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v3, v7}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 76
    new-instance v7, Landroid/widget/TextView;

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v8}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 77
    new-instance v8, Landroid/widget/TextView;

    iget-object v9, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v9}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 78
    new-instance v9, Landroid/widget/TextView;

    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v10}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 79
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v11, 0x2d5ed81838230125L    # 3.7854166439968466E-90

    invoke-static {v11, v12}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget v11, v11, Lcom/e39/ak/e39ibus/app/t1/d;->B0:I

    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 80
    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget v10, v10, Lcom/e39/ak/e39ibus/app/t1/d;->r0:I

    int-to-float v10, v10

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setTextSize(F)V

    const-wide v10, 0x2d5ed81238230125L    # 3.7854054079735954E-90

    .line 81
    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 82
    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget v10, v10, Lcom/e39/ak/e39ibus/app/t1/d;->r0:I

    int-to-float v10, v10

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v10, 0x14

    .line 83
    invoke-virtual {v8, v10, v6, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    const-wide v10, 0x2d5ed80838230125L    # 3.7853866812681766E-90

    .line 84
    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 85
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget v2, v2, Lcom/e39/ak/e39ibus/app/t1/d;->r0:I

    int-to-float v2, v2

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v2, 0x14

    .line 86
    invoke-virtual {v9, v2, v6, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 87
    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 88
    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 89
    invoke-virtual {v3, v7}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 90
    invoke-virtual {v3, v8}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 91
    invoke-virtual {v3, v9}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 92
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/d;->s0:Landroid/widget/TableLayout;

    invoke-virtual {v2, v3}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    :cond_11
    const-wide v2, 0x2d5ed80638230125L    # 3.785382935927093E-90

    .line 93
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 94
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/d;->s0:Landroid/widget/TableLayout;

    invoke-virtual {v2}, Landroid/widget/TableLayout;->removeAllViews()V

    .line 95
    new-instance v2, Landroid/widget/TableRow;

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 96
    new-instance v3, Landroid/widget/TextView;

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v7}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v3, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 97
    new-instance v7, Landroid/widget/TextView;

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v8}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-wide v8, 0x2d5ed8fc38230125L    # 3.7858436128803946E-90

    .line 98
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-wide v8, 0x2d5ed8f138230125L    # 3.785823013504434E-90

    .line 99
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 100
    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setTextAlignment(I)V

    const/16 v8, 0x14

    .line 101
    invoke-virtual {v7, v8, v6, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 102
    invoke-virtual {v2, v3}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 103
    invoke-virtual {v2, v7}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 104
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/t1/d;->s0:Landroid/widget/TableLayout;

    invoke-virtual {v3, v2}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    .line 105
    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/t1/d;->q0:Landroid/widget/TextView;

    const-wide v7, 0x2d5ed8ef38230125L    # 3.78581926816335E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_12
    const-wide v2, 0x2d5ed8ea38230125L    # 3.7858099048106408E-90

    .line 106
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_13

    .line 107
    new-instance v2, Landroid/widget/TableRow;

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 108
    new-instance v3, Landroid/widget/TextView;

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v7}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v3, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 109
    new-instance v7, Landroid/widget/TextView;

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v8}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-wide v8, 0x2d5ed8e038230125L    # 3.785791178105222E-90

    .line 110
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-wide v8, 0x2d5ed8d738230125L    # 3.785774324070345E-90

    .line 111
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 112
    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setTextAlignment(I)V

    const/16 v8, 0x14

    .line 113
    invoke-virtual {v7, v8, v6, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 114
    invoke-virtual {v2, v3}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 115
    invoke-virtual {v2, v7}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 116
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/t1/d;->s0:Landroid/widget/TableLayout;

    invoke-virtual {v3, v2}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    :cond_13
    const-wide v2, 0x2d5ed8cd38230125L    # 3.7857555973649263E-90

    .line 117
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 118
    new-instance v2, Landroid/widget/TableRow;

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 119
    new-instance v3, Landroid/widget/TextView;

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v7}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v3, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 120
    new-instance v7, Landroid/widget/TextView;

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v8}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-wide v8, 0x2d5ed8cb38230125L    # 3.7857518520238426E-90

    .line 121
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-wide v8, 0x2d5ed8bc38230125L    # 3.7857237619657144E-90

    .line 122
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 123
    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setTextAlignment(I)V

    const/16 v8, 0x14

    .line 124
    invoke-virtual {v7, v8, v6, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 125
    invoke-virtual {v2, v3}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 126
    invoke-virtual {v2, v7}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 127
    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/t1/d;->s0:Landroid/widget/TableLayout;

    invoke-virtual {v3, v2}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    :cond_14
    const-wide v2, 0x2d5ed8ba38230125L    # 3.7857200166246307E-90

    .line 128
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_15

    const-wide v2, 0x2d5ed8b038230125L    # 3.785701289919212E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_15

    .line 129
    new-instance v2, Landroid/widget/TableRow;

    iget-object v3, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v3}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 130
    new-instance v3, Landroid/widget/TextView;

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v7}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v3, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 131
    new-instance v7, Landroid/widget/TextView;

    iget-object v8, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    invoke-virtual {v8}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 132
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v9, 0x2d5ed8aa38230125L    # 3.7856900538959607E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v9, 0x2d5ed8a338230125L    # 3.7856769452021675E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-wide v8, 0x2d5ed89938230125L    # 3.7856582184967488E-90

    .line 133
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 134
    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setTextAlignment(I)V

    const/16 v0, 0x14

    .line 135
    invoke-virtual {v7, v0, v6, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 136
    invoke-virtual {v2, v3}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 137
    invoke-virtual {v2, v7}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 138
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/t1/d$d;->a:Lcom/e39/ak/e39ibus/app/t1/d;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/t1/d;->s0:Landroid/widget/TableLayout;

    invoke-virtual {v0, v2}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_c

    :catch_0
    move-exception v0

    .line 139
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_15
    :goto_c
    return-void
.end method

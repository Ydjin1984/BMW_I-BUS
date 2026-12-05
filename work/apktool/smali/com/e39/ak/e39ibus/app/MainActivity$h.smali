.class Lcom/e39/ak/e39ibus/app/MainActivity$h;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/MainActivity;->l0()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:[Ljava/lang/String;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity;[Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->b:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 18

    move-object/from16 v0, p0

    .line 1
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->b:[Ljava/lang/String;

    aget-object v1, v1, p2

    .line 2
    sput-object v1, Lcom/e39/ak/e39ibus/app/o1;->r0:Ljava/lang/String;

    .line 3
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v2, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/16 v2, 0x12c

    const/16 v6, 0x55

    const-wide v7, 0x3fd70a3d70a3d70aL    # 0.36

    const/4 v9, 0x3

    const/4 v10, 0x6

    const v3, 0x7f120201

    const v4, 0x7f120196

    const v5, 0x7f1201db

    const v15, 0x7f120195

    const v13, 0x7f1201de

    const v14, 0x7f12024a

    const v11, 0x7f12021e

    const v12, 0x7f120226

    packed-switch p2, :pswitch_data_0

    .line 4
    sput-object v1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v1, 0x2d5ee5f338230125L    # 3.792059006408884E-90

    .line 5
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    const-wide v1, 0x2d5ee5e838230125L    # 3.7920384070329233E-90

    .line 6
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/o1;->T2:Ljava/lang/String;

    const/4 v1, 0x0

    .line 7
    sput v1, Lcom/e39/ak/e39ibus/app/o1;->L5:I

    .line 8
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v12}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v7, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    invoke-interface {v1, v2, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 9
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v11}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v7, Lcom/e39/ak/e39ibus/app/o1;->T2:Ljava/lang/String;

    invoke-interface {v1, v2, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 10
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v14}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v7, Lcom/e39/ak/e39ibus/app/o1;->L5:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v1, v2, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 11
    sput v6, Lcom/e39/ak/e39ibus/app/j2/a;->H0:I

    const-wide v1, 0x3fd3d70a3d70a3d7L    # 0.31

    .line 12
    sput-wide v1, Lcom/e39/ak/e39ibus/app/q2;->j:D

    const-wide v1, 0x4001ae147ae147aeL    # 2.21

    .line 13
    sput-wide v1, Lcom/e39/ak/e39ibus/app/q2;->k:D

    const/16 v1, 0x73a

    .line 14
    sput v1, Lcom/e39/ak/e39ibus/app/q2;->u:I

    const/16 v1, 0x11e

    .line 15
    sput v1, Lcom/e39/ak/e39ibus/app/q2;->r:I

    .line 16
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v13}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v6, Lcom/e39/ak/e39ibus/app/j2/a;->H0:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 17
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v15}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-wide v6, Lcom/e39/ak/e39ibus/app/q2;->j:D

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 18
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-wide v5, Lcom/e39/ak/e39ibus/app/q2;->k:D

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 19
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v4, Lcom/e39/ak/e39ibus/app/q2;->u:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 20
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/e39/ak/e39ibus/app/q2;->r:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 21
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v12}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_0

    :pswitch_0
    const-wide v1, 0x2d5ee58638230125L    # 3.7918548853198193E-90

    .line 22
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v1, 0x2d5ee47d38230125L    # 3.791358627626222E-90

    .line 23
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    const-wide v1, 0x2d5ee47538230125L    # 3.791343646261887E-90

    .line 24
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/o1;->T2:Ljava/lang/String;

    .line 25
    sput v9, Lcom/e39/ak/e39ibus/app/o1;->L5:I

    .line 26
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v12}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v6, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 27
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v11}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v6, Lcom/e39/ak/e39ibus/app/o1;->T2:Ljava/lang/String;

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 28
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v14}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v6, Lcom/e39/ak/e39ibus/app/o1;->L5:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/16 v1, 0x32

    .line 29
    sput v1, Lcom/e39/ak/e39ibus/app/j2/a;->H0:I

    .line 30
    sput-wide v7, Lcom/e39/ak/e39ibus/app/q2;->j:D

    const-wide v1, 0x3fffae147ae147aeL    # 1.98

    .line 31
    sput-wide v1, Lcom/e39/ak/e39ibus/app/q2;->k:D

    const/16 v1, 0x514

    .line 32
    sput v1, Lcom/e39/ak/e39ibus/app/q2;->u:I

    const/16 v1, 0x96

    .line 33
    sput v1, Lcom/e39/ak/e39ibus/app/q2;->r:I

    .line 34
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v13}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v6, Lcom/e39/ak/e39ibus/app/j2/a;->H0:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 35
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v15}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-wide v6, Lcom/e39/ak/e39ibus/app/q2;->j:D

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 36
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-wide v5, Lcom/e39/ak/e39ibus/app/q2;->k:D

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 37
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v4, Lcom/e39/ak/e39ibus/app/q2;->u:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 38
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/e39/ak/e39ibus/app/q2;->r:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_0

    :pswitch_1
    const-wide v6, 0x2d5ee59b38230125L    # 3.7918942114011988E-90

    .line 39
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v6, 0x2d5ee59738230125L    # 3.7918867207190313E-90

    .line 40
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    const-wide v6, 0x2d5ee58838230125L    # 3.791858630660903E-90

    .line 41
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/o1;->T2:Ljava/lang/String;

    .line 42
    sput v9, Lcom/e39/ak/e39ibus/app/o1;->L5:I

    .line 43
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v6, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v6, v12}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    invoke-interface {v1, v6, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 44
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v6, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v6, v11}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/e39/ak/e39ibus/app/o1;->T2:Ljava/lang/String;

    invoke-interface {v1, v6, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 45
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v6, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v6, v14}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v6

    sget v7, Lcom/e39/ak/e39ibus/app/o1;->L5:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v1, v6, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/16 v1, 0x64

    .line 46
    sput v1, Lcom/e39/ak/e39ibus/app/j2/a;->H0:I

    const-wide v6, 0x3fd7ae147ae147aeL    # 0.37

    .line 47
    sput-wide v6, Lcom/e39/ak/e39ibus/app/q2;->j:D

    const-wide v6, 0x4007eb851eb851ecL    # 2.99

    .line 48
    sput-wide v6, Lcom/e39/ak/e39ibus/app/q2;->k:D

    const/16 v1, 0x9c4

    .line 49
    sput v1, Lcom/e39/ak/e39ibus/app/q2;->u:I

    .line 50
    sput v2, Lcom/e39/ak/e39ibus/app/q2;->r:I

    .line 51
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v13}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v6, Lcom/e39/ak/e39ibus/app/j2/a;->H0:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 52
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v15}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-wide v6, Lcom/e39/ak/e39ibus/app/q2;->j:D

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 53
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-wide v5, Lcom/e39/ak/e39ibus/app/q2;->k:D

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 54
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v4, Lcom/e39/ak/e39ibus/app/q2;->u:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 55
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/e39/ak/e39ibus/app/q2;->r:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_0

    :pswitch_2
    const-wide v1, 0x2d5ee5a738230125L    # 3.7919166834477013E-90

    .line 56
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v1, 0x2d5ee5a338230125L    # 3.7919091927655338E-90

    .line 57
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    const-wide v1, 0x2d5ee59f38230125L    # 3.7919017020833663E-90

    .line 58
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/o1;->T2:Ljava/lang/String;

    .line 59
    sput v10, Lcom/e39/ak/e39ibus/app/o1;->L5:I

    .line 60
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v12}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v9, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    invoke-interface {v1, v2, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 61
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v11}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v9, Lcom/e39/ak/e39ibus/app/o1;->T2:Ljava/lang/String;

    invoke-interface {v1, v2, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 62
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v14}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v9, Lcom/e39/ak/e39ibus/app/o1;->L5:I

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v1, v2, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 63
    sput v6, Lcom/e39/ak/e39ibus/app/j2/a;->H0:I

    .line 64
    sput-wide v7, Lcom/e39/ak/e39ibus/app/q2;->j:D

    const-wide v1, 0x3ffe8f5c28f5c28fL    # 1.91

    .line 65
    sput-wide v1, Lcom/e39/ak/e39ibus/app/q2;->k:D

    const/16 v1, 0x640

    .line 66
    sput v1, Lcom/e39/ak/e39ibus/app/q2;->u:I

    const/16 v1, 0xc8

    .line 67
    sput v1, Lcom/e39/ak/e39ibus/app/q2;->r:I

    .line 68
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v13}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v6, Lcom/e39/ak/e39ibus/app/j2/a;->H0:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 69
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v15}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-wide v6, Lcom/e39/ak/e39ibus/app/q2;->j:D

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 70
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-wide v5, Lcom/e39/ak/e39ibus/app/q2;->k:D

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 71
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v4, Lcom/e39/ak/e39ibus/app/q2;->u:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 72
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/e39/ak/e39ibus/app/q2;->r:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_0

    :pswitch_3
    const-wide v1, 0x2d5ee5b138230125L    # 3.79193541015312E-90

    .line 73
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v1, 0x2d5ee5ad38230125L    # 3.7919279194709525E-90

    .line 74
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    const-wide v1, 0x2d5ee5ab38230125L    # 3.791924174129869E-90

    .line 75
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/o1;->T2:Ljava/lang/String;

    .line 76
    sput v10, Lcom/e39/ak/e39ibus/app/o1;->L5:I

    .line 77
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v12}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v7, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    invoke-interface {v1, v2, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 78
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v11}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v7, Lcom/e39/ak/e39ibus/app/o1;->T2:Ljava/lang/String;

    invoke-interface {v1, v2, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 79
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v14}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v7, Lcom/e39/ak/e39ibus/app/o1;->L5:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v1, v2, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 80
    sput v6, Lcom/e39/ak/e39ibus/app/j2/a;->H0:I

    const-wide v1, 0x3fd6666666666666L    # 0.35

    .line 81
    sput-wide v1, Lcom/e39/ak/e39ibus/app/q2;->j:D

    const-wide/high16 v1, 0x4004000000000000L    # 2.5

    .line 82
    sput-wide v1, Lcom/e39/ak/e39ibus/app/q2;->k:D

    const/16 v1, 0x76c

    .line 83
    sput v1, Lcom/e39/ak/e39ibus/app/q2;->u:I

    const/16 v1, 0xfa

    .line 84
    sput v1, Lcom/e39/ak/e39ibus/app/q2;->r:I

    .line 85
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v13}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v6, Lcom/e39/ak/e39ibus/app/j2/a;->H0:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 86
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v15}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-wide v6, Lcom/e39/ak/e39ibus/app/q2;->j:D

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 87
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-wide v5, Lcom/e39/ak/e39ibus/app/q2;->k:D

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 88
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v4, Lcom/e39/ak/e39ibus/app/q2;->u:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 89
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/e39/ak/e39ibus/app/q2;->r:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_0

    .line 90
    :pswitch_4
    sput-object v1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v16, 0x2d5ee5bd38230125L    # 3.7919578821996226E-90

    .line 91
    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    const-wide v16, 0x2d5ee5bb38230125L    # 3.791954136858539E-90

    .line 92
    invoke-static/range {v16 .. v17}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/o1;->T2:Ljava/lang/String;

    .line 93
    sput v9, Lcom/e39/ak/e39ibus/app/o1;->L5:I

    .line 94
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v6, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v6, v12}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v6

    sget-object v9, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    invoke-interface {v1, v6, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 95
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v6, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v6, v11}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v6

    sget-object v9, Lcom/e39/ak/e39ibus/app/o1;->T2:Ljava/lang/String;

    invoke-interface {v1, v6, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 96
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v6, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v6, v14}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v6

    sget v9, Lcom/e39/ak/e39ibus/app/o1;->L5:I

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v1, v6, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/16 v1, 0x5d

    .line 97
    sput v1, Lcom/e39/ak/e39ibus/app/j2/a;->H0:I

    .line 98
    sput-wide v7, Lcom/e39/ak/e39ibus/app/q2;->j:D

    const-wide v6, 0x400599999999999aL    # 2.7

    .line 99
    sput-wide v6, Lcom/e39/ak/e39ibus/app/q2;->k:D

    const/16 v1, 0x898

    .line 100
    sput v1, Lcom/e39/ak/e39ibus/app/q2;->u:I

    .line 101
    sput v2, Lcom/e39/ak/e39ibus/app/q2;->r:I

    .line 102
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v13}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v6, Lcom/e39/ak/e39ibus/app/j2/a;->H0:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 103
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v15}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-wide v6, Lcom/e39/ak/e39ibus/app/q2;->j:D

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 104
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-wide v5, Lcom/e39/ak/e39ibus/app/q2;->k:D

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 105
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v4, Lcom/e39/ak/e39ibus/app/q2;->u:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 106
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/e39/ak/e39ibus/app/q2;->r:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_0

    .line 107
    :pswitch_5
    sput-object v1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v1, 0x2d5ee5c838230125L    # 3.7919784815755832E-90

    .line 108
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    const-wide v1, 0x2d5ee5c138230125L    # 3.79196537288179E-90

    .line 109
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/o1;->T2:Ljava/lang/String;

    .line 110
    sput v10, Lcom/e39/ak/e39ibus/app/o1;->L5:I

    .line 111
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v12}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v6, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 112
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v11}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v6, Lcom/e39/ak/e39ibus/app/o1;->T2:Ljava/lang/String;

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 113
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v14}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v6, Lcom/e39/ak/e39ibus/app/o1;->L5:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/16 v1, 0x41

    .line 114
    sput v1, Lcom/e39/ak/e39ibus/app/j2/a;->H0:I

    const-wide v1, 0x3fd28f5c28f5c28fL    # 0.29

    .line 115
    sput-wide v1, Lcom/e39/ak/e39ibus/app/q2;->j:D

    const-wide v1, 0x40007ae147ae147bL    # 2.06

    .line 116
    sput-wide v1, Lcom/e39/ak/e39ibus/app/q2;->k:D

    const/16 v1, 0x5dc

    .line 117
    sput v1, Lcom/e39/ak/e39ibus/app/q2;->u:I

    const/16 v1, 0xc0

    .line 118
    sput v1, Lcom/e39/ak/e39ibus/app/q2;->r:I

    .line 119
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v13}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v6, Lcom/e39/ak/e39ibus/app/j2/a;->H0:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 120
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v15}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-wide v6, Lcom/e39/ak/e39ibus/app/q2;->j:D

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 121
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-wide v5, Lcom/e39/ak/e39ibus/app/q2;->k:D

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 122
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v4, Lcom/e39/ak/e39ibus/app/q2;->u:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 123
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/e39/ak/e39ibus/app/q2;->r:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_0

    .line 124
    :pswitch_6
    sput-object v1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v1, 0x2d5ee5d538230125L    # 3.7920028262926276E-90

    .line 125
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    const-wide v1, 0x2d5ee5d238230125L    # 3.791997208281002E-90

    .line 126
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/o1;->T2:Ljava/lang/String;

    const/4 v1, 0x0

    .line 127
    sput v1, Lcom/e39/ak/e39ibus/app/o1;->L5:I

    .line 128
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v12}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v6, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 129
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v11}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v6, Lcom/e39/ak/e39ibus/app/o1;->T2:Ljava/lang/String;

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 130
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v14}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v6, Lcom/e39/ak/e39ibus/app/o1;->L5:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/16 v1, 0x46

    .line 131
    sput v1, Lcom/e39/ak/e39ibus/app/j2/a;->H0:I

    const-wide v1, 0x3fd28f5c28f5c28fL    # 0.29

    .line 132
    sput-wide v1, Lcom/e39/ak/e39ibus/app/q2;->j:D

    const-wide v1, 0x40015c28f5c28f5cL    # 2.17

    .line 133
    sput-wide v1, Lcom/e39/ak/e39ibus/app/q2;->k:D

    const/16 v1, 0x640

    .line 134
    sput v1, Lcom/e39/ak/e39ibus/app/q2;->u:I

    const/16 v1, 0xfa

    .line 135
    sput v1, Lcom/e39/ak/e39ibus/app/q2;->r:I

    .line 136
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v13}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v6, Lcom/e39/ak/e39ibus/app/j2/a;->H0:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 137
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v15}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-wide v6, Lcom/e39/ak/e39ibus/app/q2;->j:D

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 138
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-wide v5, Lcom/e39/ak/e39ibus/app/q2;->k:D

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 139
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v4, Lcom/e39/ak/e39ibus/app/q2;->u:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 140
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/e39/ak/e39ibus/app/q2;->r:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_0

    .line 141
    :pswitch_7
    sput-object v1, Lcom/e39/ak/e39ibus/app/o1;->q0:Ljava/lang/String;

    const-wide v1, 0x2d5ee5e638230125L    # 3.7920346616918395E-90

    .line 142
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    const-wide v1, 0x2d5ee5df38230125L    # 3.7920215529980464E-90

    .line 143
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/o1;->T2:Ljava/lang/String;

    const/4 v1, 0x0

    .line 144
    sput v1, Lcom/e39/ak/e39ibus/app/o1;->L5:I

    .line 145
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v12}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v6, Lcom/e39/ak/e39ibus/app/MainActivity;->C:Ljava/lang/String;

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 146
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v11}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v6, Lcom/e39/ak/e39ibus/app/o1;->T2:Ljava/lang/String;

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 147
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v14}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v6, Lcom/e39/ak/e39ibus/app/o1;->L5:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/16 v1, 0x46

    .line 148
    sput v1, Lcom/e39/ak/e39ibus/app/j2/a;->H0:I

    const-wide v1, 0x3fd28f5c28f5c28fL    # 0.29

    .line 149
    sput-wide v1, Lcom/e39/ak/e39ibus/app/q2;->j:D

    const-wide v1, 0x40015c28f5c28f5cL    # 2.17

    .line 150
    sput-wide v1, Lcom/e39/ak/e39ibus/app/q2;->k:D

    const/16 v1, 0x640

    .line 151
    sput v1, Lcom/e39/ak/e39ibus/app/q2;->u:I

    const/16 v1, 0xfa

    .line 152
    sput v1, Lcom/e39/ak/e39ibus/app/q2;->r:I

    .line 153
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v13}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v6, Lcom/e39/ak/e39ibus/app/j2/a;->H0:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 154
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v15}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-wide v6, Lcom/e39/ak/e39ibus/app/q2;->j:D

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 155
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-wide v5, Lcom/e39/ak/e39ibus/app/q2;->k:D

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 156
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v4, Lcom/e39/ak/e39ibus/app/q2;->u:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 157
    sget-object v1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/MainActivity$h;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/e39/ak/e39ibus/app/q2;->r:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :goto_0
    return-void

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

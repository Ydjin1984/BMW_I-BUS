.class Lcom/e39/ak/e39ibus/app/f1/b/a$i;
.super Ljava/lang/Object;
.source "Equalizer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/f1/b/a;->W1([I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:[I

.field final synthetic c:Lcom/e39/ak/e39ibus/app/f1/b/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/f1/b/a;[I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->b:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 23

    move-object/from16 v0, p0

    const/4 v1, 0x0

    .line 1
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/f1/b/a;->d0:Z

    .line 2
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->b:[I

    const/4 v3, 0x4

    aget v2, v2, v3

    const-string v3, "DSP-Memo"

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_0

    .line 3
    :pswitch_0
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v4, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->u0:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f120531

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/f1/b/a;->V1()V

    .line 5
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_0

    .line 6
    :pswitch_1
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v4, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->u0:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f120530

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/f1/b/a;->V1()V

    .line 8
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_0

    .line 9
    :pswitch_2
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v4, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->u0:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f12052f

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 10
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/f1/b/a;->V1()V

    .line 11
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_0

    .line 12
    :pswitch_3
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v4, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->u0:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f12006a

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 13
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/f1/b/a;->U1()V

    .line 14
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 15
    :pswitch_4
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v4, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->u0:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f12016a

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 16
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/f1/b/a;->U1()V

    .line 17
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 18
    :pswitch_5
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v4, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->u0:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f120094

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 19
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/f1/b/a;->U1()V

    .line 20
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    iget-object v4, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    invoke-virtual {v4}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 21
    :goto_0
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->b:[I

    const/4 v4, 0x5

    aget v3, v3, v4

    const-string v5, "room"

    invoke-interface {v2, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 22
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->b:[I

    const/4 v5, 0x6

    aget v3, v3, v5

    add-int/lit8 v3, v3, -0x20

    const-string v5, "echo"

    invoke-interface {v2, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 23
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->b:[I

    const/4 v3, 0x7

    aget v2, v2, v3

    const/16 v5, 0x14

    const/16 v6, 0x19

    const/16 v7, 0x1e

    const/16 v8, 0x23

    const/16 v9, 0x28

    const/16 v10, 0x2d

    const/16 v11, 0x64

    const/16 v12, 0x5f

    const/16 v13, 0x5a

    const/16 v14, 0x55

    const/16 v15, 0x50

    const/16 v16, 0x4b

    const/16 v17, 0x46

    const/16 v18, 0x41

    const/16 v19, 0x3c

    const/16 v20, 0x37

    const/16 v21, 0xa

    const/16 v22, 0x32

    packed-switch v2, :pswitch_data_1

    packed-switch v2, :pswitch_data_2

    goto :goto_1

    :pswitch_6
    const/16 v2, 0x1a

    goto :goto_2

    :pswitch_7
    const/4 v2, 0x5

    goto :goto_2

    :pswitch_8
    const/16 v2, 0xa

    goto :goto_2

    :pswitch_9
    const/16 v2, 0xf

    goto :goto_2

    :pswitch_a
    const/16 v2, 0x14

    goto :goto_2

    :pswitch_b
    const/16 v2, 0x19

    goto :goto_2

    :pswitch_c
    const/16 v2, 0x1e

    goto :goto_2

    :pswitch_d
    const/16 v2, 0x23

    goto :goto_2

    :pswitch_e
    const/16 v2, 0x28

    goto :goto_2

    :pswitch_f
    const/16 v2, 0x2d

    goto :goto_2

    :pswitch_10
    const/16 v2, 0x64

    goto :goto_2

    :pswitch_11
    const/16 v2, 0x5f

    goto :goto_2

    :pswitch_12
    const/16 v2, 0x5a

    goto :goto_2

    :pswitch_13
    const/16 v2, 0x55

    goto :goto_2

    :pswitch_14
    const/16 v2, 0x50

    goto :goto_2

    :pswitch_15
    const/16 v2, 0x4b

    goto :goto_2

    :pswitch_16
    const/16 v2, 0x46

    goto :goto_2

    :pswitch_17
    const/16 v2, 0x41

    goto :goto_2

    :pswitch_18
    const/16 v2, 0x3c

    goto :goto_2

    :pswitch_19
    const/16 v2, 0x37

    goto :goto_2

    :goto_1
    :pswitch_1a
    const/16 v2, 0x32

    .line 24
    :goto_2
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/f1/b/a;->h0:Landroid/widget/SeekBar;

    div-int/2addr v2, v4

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 25
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v3, "80Hz"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 26
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->b:[I

    const/16 v2, 0x8

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_3

    packed-switch v1, :pswitch_data_4

    goto :goto_3

    :pswitch_1b
    const/4 v1, 0x0

    goto :goto_4

    :pswitch_1c
    const/4 v1, 0x5

    goto :goto_4

    :pswitch_1d
    const/16 v1, 0xa

    goto :goto_4

    :pswitch_1e
    const/16 v1, 0xf

    goto :goto_4

    :pswitch_1f
    const/16 v1, 0x14

    goto :goto_4

    :pswitch_20
    const/16 v1, 0x19

    goto :goto_4

    :pswitch_21
    const/16 v1, 0x1e

    goto :goto_4

    :pswitch_22
    const/16 v1, 0x23

    goto :goto_4

    :pswitch_23
    const/16 v1, 0x28

    goto :goto_4

    :pswitch_24
    const/16 v1, 0x2d

    goto :goto_4

    :pswitch_25
    const/16 v1, 0x64

    goto :goto_4

    :pswitch_26
    const/16 v1, 0x5f

    goto :goto_4

    :pswitch_27
    const/16 v1, 0x5a

    goto :goto_4

    :pswitch_28
    const/16 v1, 0x55

    goto :goto_4

    :pswitch_29
    const/16 v1, 0x50

    goto :goto_4

    :pswitch_2a
    const/16 v1, 0x4b

    goto :goto_4

    :pswitch_2b
    const/16 v1, 0x46

    goto :goto_4

    :pswitch_2c
    const/16 v1, 0x41

    goto :goto_4

    :pswitch_2d
    const/16 v1, 0x3c

    goto :goto_4

    :pswitch_2e
    const/16 v1, 0x37

    goto :goto_4

    :goto_3
    :pswitch_2f
    const/16 v1, 0x32

    .line 27
    :goto_4
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->i0:Landroid/widget/SeekBar;

    div-int/2addr v1, v4

    invoke-virtual {v2, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 28
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "200Hz"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 29
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->b:[I

    const/16 v2, 0x9

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_5

    packed-switch v1, :pswitch_data_6

    goto :goto_5

    :pswitch_30
    const/4 v1, 0x0

    goto :goto_6

    :pswitch_31
    const/4 v1, 0x5

    goto :goto_6

    :pswitch_32
    const/16 v1, 0xa

    goto :goto_6

    :pswitch_33
    const/16 v1, 0xf

    goto :goto_6

    :pswitch_34
    const/16 v1, 0x14

    goto :goto_6

    :pswitch_35
    const/16 v1, 0x19

    goto :goto_6

    :pswitch_36
    const/16 v1, 0x1e

    goto :goto_6

    :pswitch_37
    const/16 v1, 0x23

    goto :goto_6

    :pswitch_38
    const/16 v1, 0x28

    goto :goto_6

    :pswitch_39
    const/16 v1, 0x2d

    goto :goto_6

    :pswitch_3a
    const/16 v1, 0x64

    goto :goto_6

    :pswitch_3b
    const/16 v1, 0x5f

    goto :goto_6

    :pswitch_3c
    const/16 v1, 0x5a

    goto :goto_6

    :pswitch_3d
    const/16 v1, 0x55

    goto :goto_6

    :pswitch_3e
    const/16 v1, 0x50

    goto :goto_6

    :pswitch_3f
    const/16 v1, 0x4b

    goto :goto_6

    :pswitch_40
    const/16 v1, 0x46

    goto :goto_6

    :pswitch_41
    const/16 v1, 0x41

    goto :goto_6

    :pswitch_42
    const/16 v1, 0x3c

    goto :goto_6

    :pswitch_43
    const/16 v1, 0x37

    goto :goto_6

    :goto_5
    :pswitch_44
    const/16 v1, 0x32

    .line 30
    :goto_6
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->j0:Landroid/widget/SeekBar;

    div-int/2addr v1, v4

    invoke-virtual {v2, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 31
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "500Hz"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 32
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->b:[I

    aget v1, v1, v21

    packed-switch v1, :pswitch_data_7

    packed-switch v1, :pswitch_data_8

    goto :goto_7

    :pswitch_45
    const/4 v1, 0x0

    goto :goto_8

    :pswitch_46
    const/4 v1, 0x5

    goto :goto_8

    :pswitch_47
    const/16 v1, 0xa

    goto :goto_8

    :pswitch_48
    const/16 v1, 0xf

    goto :goto_8

    :pswitch_49
    const/16 v1, 0x14

    goto :goto_8

    :pswitch_4a
    const/16 v1, 0x19

    goto :goto_8

    :pswitch_4b
    const/16 v1, 0x1e

    goto :goto_8

    :pswitch_4c
    const/16 v1, 0x23

    goto :goto_8

    :pswitch_4d
    const/16 v1, 0x28

    goto :goto_8

    :pswitch_4e
    const/16 v1, 0x2d

    goto :goto_8

    :pswitch_4f
    const/16 v1, 0x64

    goto :goto_8

    :pswitch_50
    const/16 v1, 0x5f

    goto :goto_8

    :pswitch_51
    const/16 v1, 0x5a

    goto :goto_8

    :pswitch_52
    const/16 v1, 0x55

    goto :goto_8

    :pswitch_53
    const/16 v1, 0x50

    goto :goto_8

    :pswitch_54
    const/16 v1, 0x4b

    goto :goto_8

    :pswitch_55
    const/16 v1, 0x46

    goto :goto_8

    :pswitch_56
    const/16 v1, 0x41

    goto :goto_8

    :pswitch_57
    const/16 v1, 0x3c

    goto :goto_8

    :pswitch_58
    const/16 v1, 0x37

    goto :goto_8

    :goto_7
    :pswitch_59
    const/16 v1, 0x32

    .line 33
    :goto_8
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->k0:Landroid/widget/SeekBar;

    div-int/2addr v1, v4

    invoke-virtual {v2, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 34
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "1kHz"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 35
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->b:[I

    const/16 v2, 0xb

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_9

    packed-switch v1, :pswitch_data_a

    goto :goto_9

    :pswitch_5a
    const/4 v1, 0x0

    goto :goto_a

    :pswitch_5b
    const/4 v1, 0x5

    goto :goto_a

    :pswitch_5c
    const/16 v1, 0xa

    goto :goto_a

    :pswitch_5d
    const/16 v1, 0xf

    goto :goto_a

    :pswitch_5e
    const/16 v1, 0x14

    goto :goto_a

    :pswitch_5f
    const/16 v1, 0x19

    goto :goto_a

    :pswitch_60
    const/16 v1, 0x1e

    goto :goto_a

    :pswitch_61
    const/16 v1, 0x23

    goto :goto_a

    :pswitch_62
    const/16 v1, 0x28

    goto :goto_a

    :pswitch_63
    const/16 v1, 0x2d

    goto :goto_a

    :pswitch_64
    const/16 v1, 0x64

    goto :goto_a

    :pswitch_65
    const/16 v1, 0x5f

    goto :goto_a

    :pswitch_66
    const/16 v1, 0x5a

    goto :goto_a

    :pswitch_67
    const/16 v1, 0x55

    goto :goto_a

    :pswitch_68
    const/16 v1, 0x50

    goto :goto_a

    :pswitch_69
    const/16 v1, 0x4b

    goto :goto_a

    :pswitch_6a
    const/16 v1, 0x46

    goto :goto_a

    :pswitch_6b
    const/16 v1, 0x41

    goto :goto_a

    :pswitch_6c
    const/16 v1, 0x3c

    goto :goto_a

    :pswitch_6d
    const/16 v1, 0x37

    goto :goto_a

    :goto_9
    :pswitch_6e
    const/16 v1, 0x32

    .line 36
    :goto_a
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->l0:Landroid/widget/SeekBar;

    div-int/2addr v1, v4

    invoke-virtual {v2, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 37
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "2kHz"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 38
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->b:[I

    const/16 v2, 0xc

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_b

    packed-switch v1, :pswitch_data_c

    goto :goto_b

    :pswitch_6f
    const/4 v1, 0x0

    goto :goto_c

    :pswitch_70
    const/4 v1, 0x5

    goto :goto_c

    :pswitch_71
    const/16 v1, 0xa

    goto :goto_c

    :pswitch_72
    const/16 v1, 0xf

    goto :goto_c

    :pswitch_73
    const/16 v1, 0x14

    goto :goto_c

    :pswitch_74
    const/16 v1, 0x19

    goto :goto_c

    :pswitch_75
    const/16 v1, 0x1e

    goto :goto_c

    :pswitch_76
    const/16 v1, 0x23

    goto :goto_c

    :pswitch_77
    const/16 v1, 0x28

    goto :goto_c

    :pswitch_78
    const/16 v1, 0x2d

    goto :goto_c

    :pswitch_79
    const/16 v1, 0x64

    goto :goto_c

    :pswitch_7a
    const/16 v1, 0x5f

    goto :goto_c

    :pswitch_7b
    const/16 v1, 0x5a

    goto :goto_c

    :pswitch_7c
    const/16 v1, 0x55

    goto :goto_c

    :pswitch_7d
    const/16 v1, 0x50

    goto :goto_c

    :pswitch_7e
    const/16 v1, 0x4b

    goto :goto_c

    :pswitch_7f
    const/16 v1, 0x46

    goto :goto_c

    :pswitch_80
    const/16 v1, 0x41

    goto :goto_c

    :pswitch_81
    const/16 v1, 0x3c

    goto :goto_c

    :pswitch_82
    const/16 v1, 0x37

    goto :goto_c

    :goto_b
    :pswitch_83
    const/16 v1, 0x32

    .line 39
    :goto_c
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->m0:Landroid/widget/SeekBar;

    div-int/2addr v1, v4

    invoke-virtual {v2, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 40
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "5kHz"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 41
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->b:[I

    const/16 v2, 0xd

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_d

    packed-switch v1, :pswitch_data_e

    goto :goto_d

    :pswitch_84
    const/4 v1, 0x0

    goto :goto_e

    :pswitch_85
    const/4 v1, 0x5

    goto :goto_e

    :pswitch_86
    const/16 v1, 0xa

    goto :goto_e

    :pswitch_87
    const/16 v1, 0xf

    goto :goto_e

    :pswitch_88
    const/16 v1, 0x14

    goto :goto_e

    :pswitch_89
    const/16 v1, 0x19

    goto :goto_e

    :pswitch_8a
    const/16 v1, 0x1e

    goto :goto_e

    :pswitch_8b
    const/16 v1, 0x23

    goto :goto_e

    :pswitch_8c
    const/16 v1, 0x28

    goto :goto_e

    :pswitch_8d
    const/16 v1, 0x2d

    goto :goto_e

    :pswitch_8e
    const/16 v1, 0x64

    goto :goto_e

    :pswitch_8f
    const/16 v1, 0x5f

    goto :goto_e

    :pswitch_90
    const/16 v1, 0x5a

    goto :goto_e

    :pswitch_91
    const/16 v1, 0x55

    goto :goto_e

    :pswitch_92
    const/16 v1, 0x50

    goto :goto_e

    :pswitch_93
    const/16 v1, 0x4b

    goto :goto_e

    :pswitch_94
    const/16 v1, 0x46

    goto :goto_e

    :pswitch_95
    const/16 v1, 0x41

    goto :goto_e

    :pswitch_96
    const/16 v1, 0x3c

    goto :goto_e

    :pswitch_97
    const/16 v1, 0x37

    goto :goto_e

    :goto_d
    :pswitch_98
    const/16 v1, 0x32

    .line 42
    :goto_e
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->n0:Landroid/widget/SeekBar;

    div-int/2addr v1, v4

    invoke-virtual {v2, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 43
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/f1/b/a$i;->c:Lcom/e39/ak/e39ibus/app/f1/b/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/f1/b/a;->g0:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "12kHz"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v1, 0x1

    .line 44
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/f1/b/a;->d0:Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x11
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x20
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x31
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x40
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
    .end packed-switch

    :pswitch_data_6
    .packed-switch 0x51
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
    .end packed-switch

    :pswitch_data_7
    .packed-switch 0x60
        :pswitch_59
        :pswitch_58
        :pswitch_57
        :pswitch_56
        :pswitch_55
        :pswitch_54
        :pswitch_53
        :pswitch_52
        :pswitch_51
        :pswitch_50
        :pswitch_4f
    .end packed-switch

    :pswitch_data_8
    .packed-switch 0x71
        :pswitch_4e
        :pswitch_4d
        :pswitch_4c
        :pswitch_4b
        :pswitch_4a
        :pswitch_49
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
    .end packed-switch

    :pswitch_data_9
    .packed-switch 0x80
        :pswitch_6e
        :pswitch_6d
        :pswitch_6c
        :pswitch_6b
        :pswitch_6a
        :pswitch_69
        :pswitch_68
        :pswitch_67
        :pswitch_66
        :pswitch_65
        :pswitch_64
    .end packed-switch

    :pswitch_data_a
    .packed-switch 0x91
        :pswitch_63
        :pswitch_62
        :pswitch_61
        :pswitch_60
        :pswitch_5f
        :pswitch_5e
        :pswitch_5d
        :pswitch_5c
        :pswitch_5b
        :pswitch_5a
    .end packed-switch

    :pswitch_data_b
    .packed-switch 0xa0
        :pswitch_83
        :pswitch_82
        :pswitch_81
        :pswitch_80
        :pswitch_7f
        :pswitch_7e
        :pswitch_7d
        :pswitch_7c
        :pswitch_7b
        :pswitch_7a
        :pswitch_79
    .end packed-switch

    :pswitch_data_c
    .packed-switch 0xb1
        :pswitch_78
        :pswitch_77
        :pswitch_76
        :pswitch_75
        :pswitch_74
        :pswitch_73
        :pswitch_72
        :pswitch_71
        :pswitch_70
        :pswitch_6f
    .end packed-switch

    :pswitch_data_d
    .packed-switch 0xc0
        :pswitch_98
        :pswitch_97
        :pswitch_96
        :pswitch_95
        :pswitch_94
        :pswitch_93
        :pswitch_92
        :pswitch_91
        :pswitch_90
        :pswitch_8f
        :pswitch_8e
    .end packed-switch

    :pswitch_data_e
    .packed-switch 0xd1
        :pswitch_8d
        :pswitch_8c
        :pswitch_8b
        :pswitch_8a
        :pswitch_89
        :pswitch_88
        :pswitch_87
        :pswitch_86
        :pswitch_85
        :pswitch_84
    .end packed-switch
.end method

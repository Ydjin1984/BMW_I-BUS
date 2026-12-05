.class Lcom/e39/ak/e39ibus/app/j2/a$p;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a;->z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/view/View;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/j2/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a;Landroid/view/View;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p;->c:Lcom/e39/ak/e39ibus/app/j2/a;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$p;->b:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 7

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p;->c:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    const v1, 0x7f1201fb

    invoke-virtual {p1, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    const-wide v1, 0x2d5e04dc38230125L    # 3.6841501117743125E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5e04da38230125L    # 3.6841463664332288E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v2, 0x2d5e04c938230125L    # 3.684114531034017E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x7

    const/16 v2, 0x8

    const/4 v3, 0x1

    const/4 v4, 0x0

    sparse-switch v0, :sswitch_data_0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    const-wide v5, 0x2d5e0b7438230125L    # 3.6873111796490007E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto/16 :goto_1

    :pswitch_1
    const-wide v5, 0x2d5e0b7c38230125L    # 3.6873261610133357E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto/16 :goto_1

    :pswitch_2
    const-wide v5, 0x2d5e048438230125L    # 3.6839853167666273E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto/16 :goto_1

    :pswitch_3
    const-wide v5, 0x2d5e048c38230125L    # 3.6840002981309624E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :pswitch_4
    const-wide v5, 0x2d5e049438230125L    # 3.6840152794952974E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_0
    const-wide v5, 0x2d5e0b6b38230125L    # 3.687294325614124E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    goto :goto_1

    :sswitch_1
    const-wide v5, 0x2d5e04a538230125L    # 3.6840471148945093E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_2
    const-wide v5, 0x2d5e0b6c38230125L    # 3.6872961982846657E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto :goto_1

    :sswitch_3
    const-wide v5, 0x2d5e04a338230125L    # 3.6840433695534255E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_4
    const-wide v5, 0x2d5e049f38230125L    # 3.684035878871258E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v0, -0x1

    :goto_1
    const v5, 0x7f090178

    packed-switch v0, :pswitch_data_1

    goto/16 :goto_4

    .line 4
    :pswitch_5
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/e39/ak/e39ibus/app/j2/a$p$c;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/j2/a$p$c;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$p;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 5
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto/16 :goto_4

    .line 6
    :pswitch_6
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/k2;->g:Z

    if-eqz p1, :cond_1

    new-array p1, v1, [I

    .line 7
    fill-array-data p1, :array_0

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p1

    invoke-static {p1, v4}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p;->c:Lcom/e39/ak/e39ibus/app/j2/a;

    const v0, 0x7f12006b

    invoke-virtual {p1, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/j2/a;->T2(Ljava/lang/String;)V

    goto/16 :goto_4

    .line 9
    :cond_1
    sget p1, Lcom/e39/ak/e39ibus/app/o1;->S:I

    if-nez p1, :cond_4

    .line 10
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p;->c:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    const v1, 0x7f12021e

    invoke-virtual {p1, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    const-wide v5, 0x2d5e0b6338230125L    # 3.6872793442497888E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, p1, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v5, 0x2d5e0b5938230125L    # 3.68726061754437E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p;->c:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    .line 11
    invoke-virtual {p1, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p1

    const-wide v5, 0x2d5e0b5738230125L    # 3.6872568722032863E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5e0b4d38230125L    # 3.6872381454978675E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    new-array p1, v2, [I

    .line 12
    fill-array-data p1, :array_1

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p1

    invoke-static {p1, v4}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    goto/16 :goto_4

    :cond_3
    :goto_2
    new-array p1, v2, [I

    .line 13
    fill-array-data p1, :array_2

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p1

    invoke-static {p1, v4}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    goto/16 :goto_4

    .line 14
    :cond_4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p;->c:Lcom/e39/ak/e39ibus/app/j2/a;

    const v0, 0x7f12031a

    invoke-virtual {p1, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/j2/a;->T2(Ljava/lang/String;)V

    goto/16 :goto_4

    .line 15
    :pswitch_7
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/e39/ak/e39ibus/app/j2/a$p$a;

    invoke-direct {v1, p0, p1}, Lcom/e39/ak/e39ibus/app/j2/a$p$a;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$p;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 16
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 17
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p;->b:Landroid/view/View;

    check-cast p1, Landroid/view/ViewGroup;

    .line 18
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$p;->c:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c00dc

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 19
    sget-boolean v1, Lcom/e39/ak/e39ibus/app/j2/a;->N0:Z

    if-eqz v1, :cond_7

    .line 20
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p;->c:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    const v5, 0x7f12019d

    invoke-virtual {v1, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 21
    :try_start_0
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/k2;->m:Z

    .line 22
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p;->b:Landroid/view/View;

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/k2;->a(Landroid/view/View;)V

    const/16 v1, 0xff

    .line 23
    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/o1$n;->d(I)V

    .line 24
    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/o1$n;->a(I)V

    .line 25
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p;->c:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a;->f2:Lcom/e39/ak/e39ibus/app/s0;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v1

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/j2/a$p;->b:Landroid/view/View;

    invoke-virtual {v2, v1, v5, v4}, Lcom/e39/ak/e39ibus/app/s0;->a(Landroid/app/Activity;Landroid/view/View;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 26
    :catch_0
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 27
    :cond_5
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p;->b:Landroid/view/View;

    const v2, 0x7f0901b1

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    if-eqz v1, :cond_7

    .line 28
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$p;->c:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v4, v2, Lcom/e39/ak/e39ibus/app/j2/a;->i4:Z

    if-eqz v4, :cond_6

    .line 29
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/j2/a;->e2(Lcom/e39/ak/e39ibus/app/j2/a;)Landroid/view/animation/Animation;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->startAnimation(Landroid/view/animation/Animation;)V

    goto :goto_3

    .line 30
    :cond_6
    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/j2/a;->f2(Lcom/e39/ak/e39ibus/app/j2/a;)Landroid/view/animation/Animation;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 31
    :goto_3
    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v2

    new-instance v4, Lcom/e39/ak/e39ibus/app/j2/a$p$b;

    invoke-direct {v4, p0, v1, p1, v0}, Lcom/e39/ak/e39ibus/app/j2/a$p$b;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$p;Landroid/widget/RelativeLayout;Landroid/view/ViewGroup;Landroid/widget/LinearLayout;)V

    invoke-virtual {v2, v4}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    goto :goto_4

    .line 32
    :pswitch_8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p;->c:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object p1

    .line 33
    invoke-virtual {p1}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object p1

    .line 34
    new-instance v0, Lcom/e39/ak/e39ibus/app/n1;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/n1;-><init>()V

    invoke-virtual {p1, v5, v0}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/x;->i()I

    goto :goto_4

    .line 35
    :pswitch_9
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/j2/a;->j0:Z

    .line 36
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p;->c:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/e;->z()Landroidx/fragment/app/n;

    move-result-object p1

    .line 37
    invoke-virtual {p1}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object p1

    .line 38
    new-instance v0, Lcom/e39/ak/e39ibus/app/u2;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/u2;-><init>()V

    invoke-virtual {p1, v5, v0}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/x;->i()I

    :cond_7
    :goto_4
    return v3

    :sswitch_data_0
    .sparse-switch
        -0x41bc91e3 -> :sswitch_4
        0x18820 -> :sswitch_3
        0x2e3af2 -> :sswitch_2
        0x6892774 -> :sswitch_1
        0x38a2e5cc -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0xa2a55b5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_5
    .end packed-switch

    :array_0
    .array-data 4
        0x3f
        0x5
        0x24
        0xc
        0x0
        0x1
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x3f
        0x6
        0x0
        0xc
        0x0
        0x10
        0x1
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x3f
        0x6
        0x0
        0xc
        0x0
        0x8
        0x1
        0x0
    .end array-data
.end method

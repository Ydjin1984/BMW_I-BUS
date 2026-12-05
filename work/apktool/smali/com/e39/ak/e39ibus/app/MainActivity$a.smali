.class Lcom/e39/ak/e39ibus/app/MainActivity$a;
.super Landroid/content/BroadcastReceiver;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 10

    if-eqz p2, :cond_10

    .line 1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5ee09838230125L    # 3.7894915750959707E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12043c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/MainActivity;->W(Ljava/lang/String;)V

    .line 3
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5ee75b38230125L    # 3.7927331678039596E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/high16 v1, 0x1040000

    const v2, 0x1040013

    const v3, 0x7f120017

    if-eqz v0, :cond_1

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f12031b

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/e39/ak/e39ibus/app/MainActivity;->W(Ljava/lang/String;)V

    const-wide v4, 0x2d5ee73238230125L    # 3.7926563883117427E-90

    .line 5
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 6
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-direct {v0, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 7
    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 8
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v4}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f120438

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 9
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v4}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/e39/ak/e39ibus/app/MainActivity$a$a;

    invoke-direct {v5, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$a$a;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$a;)V

    invoke-virtual {v0, v4, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 10
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v4}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/e39/ak/e39ibus/app/MainActivity$a$b;

    invoke-direct {v5, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$a$b;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$a;)V

    invoke-virtual {v0, v4, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 11
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 12
    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0x2d5ee72238230125L    # 3.7926264255830726E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 13
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f12043d

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/e39/ak/e39ibus/app/MainActivity;->W(Ljava/lang/String;)V

    .line 14
    :cond_2
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0x2d5ee7ee38230125L    # 3.7930084503736155E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-wide v4, 0x2d5ee7b738230125L    # 3.7929054534938123E-90

    .line 15
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0x2d5ee7a838230125L    # 3.792877363435684E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 16
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/MainActivity;->U:Z

    if-nez v0, :cond_3

    .line 17
    new-instance v0, Ljava/lang/Thread;

    new-instance v4, Lcom/e39/ak/e39ibus/app/MainActivity$a$c;

    invoke-direct {v4, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$a$c;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$a;)V

    invoke-direct {v0, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 18
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 19
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0x2d5ee79f38230125L    # 3.7928605094008072E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const v4, 0x7f120243

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v0, :cond_7

    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v7, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_7

    const-wide v7, 0x2d5ee67538230125L    # 3.792302453579328E-90

    .line 20
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v7, 0x2d5ee67138230125L    # 3.7922949628971604E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 21
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    const v7, 0x7f120220

    invoke-virtual {p1, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 22
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-wide v7, 0x2d5ee66738230125L    # 3.7922762361917416E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 23
    sput-boolean v6, Lcom/e39/ak/e39ibus/app/p1;->I:Z

    const/high16 v7, 0x10000000

    .line 24
    invoke-virtual {v0, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 25
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const-wide v7, 0x2d5ee64f38230125L    # 3.7922312920987366E-90

    .line 26
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v8, 0x2d5ee64b38230125L    # 3.792223801416569E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v8, Lcom/e39/ak/e39ibus/app/p1;->I:Z

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_4
    const-wide v7, 0x2d5ee63138230125L    # 3.7921751119824803E-90

    .line 27
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v7, 0x2d5ee62d38230125L    # 3.792167621300313E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 28
    :cond_5
    sget-object v0, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_6

    .line 29
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->z:Landroidx/fragment/app/n;

    invoke-virtual {v0}, Landroidx/fragment/app/n;->l()Landroidx/fragment/app/x;

    move-result-object v0

    const v7, 0x7f090178

    .line 30
    new-instance v8, Lcom/e39/ak/e39ibus/app/x2;

    invoke-direct {v8}, Lcom/e39/ak/e39ibus/app/x2;-><init>()V

    invoke-virtual {v0, v7, v8}, Landroidx/fragment/app/x;->q(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/x;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/x;->i()I

    .line 31
    new-instance v0, Ljava/lang/Thread;

    new-instance v7, Lcom/e39/ak/e39ibus/app/MainActivity$a$d;

    invoke-direct {v7, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$a$d;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$a;)V

    invoke-direct {v0, v7}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 32
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_0

    .line 33
    :cond_6
    sget-object v0, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    if-eqz v0, :cond_7

    .line 34
    sget v7, Lcom/e39/ak/e39ibus/app/x2;->g0:I

    invoke-virtual {v0, v7}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 35
    :cond_7
    :goto_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v7, 0x2d5ee60638230125L    # 3.7920945871491796E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v7, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_b

    const-wide v7, 0x2d5ee6d838230125L    # 3.7924878479629737E-90

    .line 36
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v7, 0x2d5ee6d438230125L    # 3.7924803572808062E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->r:Z

    if-eqz v0, :cond_a

    .line 38
    sget-object v0, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, v5}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 39
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x18

    if-lt v0, v4, :cond_8

    .line 40
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v0

    if-nez v0, :cond_9

    .line 41
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0, v6}, Landroid/app/Activity;->moveTaskToBack(Z)Z

    goto :goto_1

    .line 42
    :cond_8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0, v6}, Landroid/app/Activity;->moveTaskToBack(Z)Z

    .line 43
    :cond_9
    :goto_1
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->r:Z

    goto :goto_2

    .line 44
    :cond_a
    sget-object v0, Lcom/e39/ak/e39ibus/app/x2;->e0:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, v5}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 45
    :cond_b
    :goto_2
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0x2d5ee6c938230125L    # 3.7924597579048456E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 46
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-boolean v4, v0, Lcom/e39/ak/e39ibus/app/MainActivity;->S:Z

    if-nez v4, :cond_c

    .line 47
    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/MainActivity;->h0()V

    .line 48
    :cond_c
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0x2d5ee6a438230125L    # 3.792390469094796E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 49
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_d

    .line 50
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/MainActivity;->j0()V

    .line 51
    :cond_d
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0x2d5ee57c38230125L    # 3.7918361586144006E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 52
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->s0()Z

    move-result v0

    if-nez v0, :cond_e

    .line 53
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/MainActivity;->R:Lcom/google/android/material/navigation/NavigationView;

    invoke-virtual {v0}, Lcom/google/android/material/navigation/NavigationView;->getMenu()Landroid/view/Menu;

    move-result-object v0

    const v4, 0x7f0902cf

    invoke-interface {v0, v4}, Landroid/view/Menu;->removeItem(I)V

    .line 54
    :cond_e
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0x2d5ee57038230125L    # 3.791813686567898E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 55
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->recreate()V

    .line 56
    :cond_f
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-wide v4, 0x2d5ee54b38230125L    # 3.7917443977578486E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_10

    .line 57
    new-instance p2, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-direct {p2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 58
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 59
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    const v3, 0x7f120068

    invoke-virtual {v0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 60
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/e39/ak/e39ibus/app/MainActivity$a$e;

    invoke-direct {v2, p0, p1}, Lcom/e39/ak/e39ibus/app/MainActivity$a$e;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$a;Landroid/content/Context;)V

    invoke-virtual {p2, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 61
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {p1, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/e39/ak/e39ibus/app/MainActivity$a$f;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/MainActivity$a$f;-><init>(Lcom/e39/ak/e39ibus/app/MainActivity$a;)V

    invoke-virtual {p2, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 62
    invoke-virtual {p2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_10
    return-void
.end method

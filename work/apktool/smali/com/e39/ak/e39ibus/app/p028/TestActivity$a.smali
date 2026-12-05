.class Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;
.super Landroid/content/BroadcastReceiver;
.source "TestActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/p028/TestActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/p028/TestActivity;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .line 1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v1, 0x2d5e3b5938230125L    # 3.710271993162953E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->j:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->g:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/c;->g:Ljava/lang/String;

    const-wide v0, 0x2d5e3b4f38230125L    # 3.7102532664575343E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    const-wide v0, 0x2d5e3b4838230125L    # 3.710240157763741E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 4
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->d:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->h:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->g:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/c;->g:Ljava/lang/String;

    const v0, 0x7f120331

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->c(Z)V

    goto/16 :goto_1

    .line 7
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->g:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/c;->g:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f120005

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->g:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/c;->g:Ljava/lang/String;

    const-wide v0, 0x2d5e3b4538230125L    # 3.7102345397521156E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->g:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/c;->g:Ljava/lang/String;

    const-wide v0, 0x2d5e3b4338230125L    # 3.710230794411032E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 8
    :cond_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->g:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/c;->g:Ljava/lang/String;

    const v0, 0x7f120096

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 9
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    invoke-direct {p1, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-wide v0, 0x2d5e3b3c38230125L    # 3.7102176857172387E-90

    .line 10
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 11
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->g:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/c;->g:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 12
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto/16 :goto_1

    .line 13
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->c(Z)V

    goto/16 :goto_1

    .line 14
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5e3b3338230125L    # 3.7102008316823618E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    const-wide v0, 0x2d5e3b1038230125L    # 3.710135288213396E-90

    .line 15
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    const-wide v0, 0x2d5e3b0a38230125L    # 3.710124052190145E-90

    .line 16
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    const-wide v0, 0x2d5e3bfc38230125L    # 3.710577238461279E-90

    .line 17
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-wide v0, 0x2d5e3bf038230125L    # 3.7105547664147765E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_6

    .line 18
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v1, 0x2d5e3bed38230125L    # 3.710549148403151E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v1, 0x2d5e3be338230125L    # 3.710530421697732E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v1, 0x2d5e3bd738230125L    # 3.7105079496512296E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->h:Ljava/lang/String;

    goto/16 :goto_1

    :cond_4
    const-wide v0, 0x2d5e3bd138230125L    # 3.7104967136279783E-90

    .line 19
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    const-wide v0, 0x2d5e3bc438230125L    # 3.710472368910934E-90

    .line 20
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    const v1, 0x7f12030b

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 21
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5e3bbb38230125L    # 3.710455514876057E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->h:Ljava/lang/String;

    .line 22
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    const v1, 0x7f12030c

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5e3bb538230125L    # 3.7104442788528058E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->i:Ljava/lang/String;

    goto :goto_1

    :cond_5
    const-wide v0, 0x2d5e3bb738230125L    # 3.7104480241938895E-90

    .line 23
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    const v0, 0x7f12011b

    invoke-virtual {p2, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 24
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5e3baa38230125L    # 3.710423679476845E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->h:Ljava/lang/String;

    .line 25
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/TestActivity$a;->a:Lcom/e39/ak/e39ibus/app/p028/TestActivity;

    const v1, 0x7f12011c

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5e3ba438230125L    # 3.710412443453594E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/e39/ak/e39ibus/app/p028/TestActivity;->i:Ljava/lang/String;

    :cond_6
    :goto_1
    return-void
.end method

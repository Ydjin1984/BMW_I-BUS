.class Lcom/e39/ak/e39ibus/app/d2$a;
.super Ljava/lang/Object;
.source "Musicreceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/d2;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/content/Intent;

.field final synthetic c:Landroid/content/Context;

.field final synthetic d:Lcom/e39/ak/e39ibus/app/d2;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/d2;Landroid/content/Intent;Landroid/content/Context;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d2$a;->d:Lcom/e39/ak/e39ibus/app/d2;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    const-wide v0, 0x2d5ef5de38230125L    # 3.799690138867032E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5ef5ce38230125L    # 3.799660176138362E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    invoke-virtual {v2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5ef5c838230125L    # 3.799648940115111E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-wide v0, 0x2d5ef5ae38230125L    # 3.799600250681022E-90

    .line 3
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v2, 0x2d5ef5a938230125L    # 3.7995908873283127E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->D5:Ljava/lang/String;

    const-wide v2, 0x2d5ef5a738230125L    # 3.799587141987229E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 5
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v2, 0x2d5ef59d38230125L    # 3.79956841528181E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5ef59b38230125L    # 3.7995646699407265E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v1, 0x2d5ef59a38230125L    # 3.7995627972701846E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 7
    :cond_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v2, 0x2d5ef59038230125L    # 3.799544070564766E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->D5:Ljava/lang/String;

    const-wide v2, 0x2d5ef58838230125L    # 3.799529089200431E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 8
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v2, 0x2d5ef58038230125L    # 3.799514107836096E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5ef47838230125L    # 3.7990197228130403E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v1, 0x2d5ef47b38230125L    # 3.799025340824666E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_1
    const-wide v1, 0x2d5ef47338230125L    # 3.799010359460331E-90

    .line 10
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2c

    .line 11
    new-instance v1, Landroid/content/Intent;

    const-wide v2, 0x2d5ef47238230125L    # 3.799008486789789E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v2, 0x2d5ef44838230125L    # 3.79892983462703E-90

    .line 12
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 13
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->d:Lcom/e39/ak/e39ibus/app/d2;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    invoke-virtual {v0, v2, v1}, Lcom/e39/ak/e39ibus/app/d2;->b(Landroid/content/Context;Landroid/content/Intent;)V

    goto/16 :goto_e

    .line 14
    :cond_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5ef42a38230125L    # 3.798873654510774E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    .line 15
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v2, 0x2d5ef40738230125L    # 3.798808111041808E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 16
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v1, 0x2d5ef4ff38230125L    # 3.7992725333361937E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v1, 0x2d5ef4f538230125L    # 3.799253806630775E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 17
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v1, 0x2d5ef4f238230125L    # 3.7992481886191493E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 18
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v2, 0x2d5ef4eb38230125L    # 3.799235079925356E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5ef4e138230125L    # 3.7992163532199374E-90

    .line 19
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    .line 20
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->C5:Z

    if-eqz v2, :cond_3

    .line 21
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5ef4e038230125L    # 3.7992144805493955E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 22
    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5ef4dc38230125L    # 3.799206989867228E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 23
    :goto_0
    new-instance v1, Landroid/content/Intent;

    const-wide v2, 0x2d5ef4d838230125L    # 3.7991994991850605E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v2, 0x2d5ef4b638230125L    # 3.7991358283866367E-90

    .line 24
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 25
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5ef49038230125L    # 3.7990646669060453E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5ef48b38230125L    # 3.799055303553336E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 26
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5ef48238230125L    # 3.799038449518459E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const-wide/16 v4, 0x0

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v2

    long-to-int v3, v2

    const-wide v6, 0x2d5efb7538230125L    # 3.802369930412458E-90

    .line 27
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-wide v2, 0x2d5efb7238230125L    # 3.8023643124008324E-90

    .line 28
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v6, 0x2d5efb6538230125L    # 3.802339967683788E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6, v4, v5}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v3

    long-to-int v4, v3

    invoke-virtual {v1, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    :cond_4
    const-wide v2, 0x2d5efb5c38230125L    # 3.802323113648911E-90

    .line 29
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->d:Lcom/e39/ak/e39ibus/app/d2;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    invoke-virtual {v0, v2, v1}, Lcom/e39/ak/e39ibus/app/d2;->b(Landroid/content/Context;Landroid/content/Intent;)V

    goto/16 :goto_e

    .line 31
    :cond_5
    new-instance v0, Landroid/content/Intent;

    const-wide v1, 0x2d5efb4538230125L    # 3.802280042226448E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v1, 0x2d5efb2338230125L    # 3.802216371428024E-90

    .line 32
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5efb1938230125L    # 3.8021976447226054E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 33
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    invoke-virtual {v1, v0}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    goto/16 :goto_e

    .line 34
    :cond_6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v2, 0x2d5efb1838230125L    # 3.8021957720520635E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 35
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v1, 0x2d5efbfa38230125L    # 3.8026189955945276E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 36
    new-instance v0, Landroid/content/Intent;

    const-wide v1, 0x2d5efbed38230125L    # 3.8025946508774832E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v1, 0x2d5efbcb38230125L    # 3.8025309800790594E-90

    .line 37
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5efba538230125L    # 3.802459818598468E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 38
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d2$a;->d:Lcom/e39/ak/e39ibus/app/d2;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    invoke-virtual {v1, v2, v0}, Lcom/e39/ak/e39ibus/app/d2;->b(Landroid/content/Context;Landroid/content/Intent;)V

    goto/16 :goto_e

    .line 39
    :cond_7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v2, 0x2d5efb9c38230125L    # 3.8024429645635912E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_8

    .line 40
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5efb9238230125L    # 3.8024242378581725E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 41
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->d:Lcom/e39/ak/e39ibus/app/d2;

    iput-boolean v2, v0, Lcom/e39/ak/e39ibus/app/d2;->j:Z

    .line 42
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v1, 0x2d5efb8738230125L    # 3.802403638482212E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5efa7838230125L    # 3.801896144765363E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 43
    new-instance v0, Landroid/content/Intent;

    const-wide v1, 0x2d5efa7438230125L    # 3.8018886540831957E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v1, 0x2d5efa5238230125L    # 3.801824983284772E-90

    .line 44
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5efa2c38230125L    # 3.8017538218041805E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-wide v1, 0x2d5efa2138230125L    # 3.80173322242822E-90

    .line 45
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    invoke-virtual {v2}, Landroid/content/Intent;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d2$a;->d:Lcom/e39/ak/e39ibus/app/d2;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    invoke-virtual {v1, v2, v0}, Lcom/e39/ak/e39ibus/app/d2;->b(Landroid/content/Context;Landroid/content/Intent;)V

    goto/16 :goto_e

    .line 47
    :cond_8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5efa1a38230125L    # 3.8017201137344267E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 48
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v2, 0x2d5efaf338230125L    # 3.802126483242014E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 49
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->d:Lcom/e39/ak/e39ibus/app/d2;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5efaeb38230125L    # 3.802111501877679E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, v0, Lcom/e39/ak/e39ibus/app/d2;->p:Z

    .line 50
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->d:Lcom/e39/ak/e39ibus/app/d2;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/d2;->p:Z

    if-eqz v0, :cond_c

    .line 51
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v2, 0x2d5efae338230125L    # 3.802096520513344E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v2, 0x2d5efad838230125L    # 3.8020759211373834E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 52
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v2, 0x2d5efad638230125L    # 3.8020721757962996E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 53
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5efacf38230125L    # 3.8020590671025065E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5efac538230125L    # 3.8020403403970877E-90

    .line 54
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    .line 55
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->C5:Z

    if-eqz v3, :cond_9

    .line 56
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5efac438230125L    # 3.802038467726546E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 57
    :cond_9
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5efac038230125L    # 3.8020309770443783E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 58
    :goto_1
    new-instance v2, Landroid/content/Intent;

    const-wide v3, 0x2d5efabc38230125L    # 3.802023486362211E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v3, 0x2d5efa9a38230125L    # 3.801959815563787E-90

    .line 59
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 60
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5ef97438230125L    # 3.801409250424475E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5ef96d38230125L    # 3.801396141730682E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 61
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5ef95c38230125L    # 3.80136430633147E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    const/16 v4, 0x2710

    if-le v3, v4, :cond_a

    const-wide v4, 0x2d5ef95538230125L    # 3.801351197637677E-90

    .line 62
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    goto :goto_2

    :cond_a
    const-wide v4, 0x2d5ef95238230125L    # 3.8013455796260514E-90

    .line 63
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    mul-int/lit16 v3, v3, 0x3e8

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    :goto_2
    const-wide v3, 0x2d5ef94b38230125L    # 3.8013324709322582E-90

    .line 64
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v5, 0x2d5ef94238230125L    # 3.8013156168973813E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    :cond_b
    const-wide v3, 0x2d5ef92d38230125L    # 3.801276290816002E-90

    .line 65
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->d:Lcom/e39/ak/e39ibus/app/d2;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    invoke-virtual {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/d2;->b(Landroid/content/Context;Landroid/content/Intent;)V

    goto/16 :goto_e

    .line 67
    :cond_c
    new-instance v0, Landroid/content/Intent;

    const-wide v1, 0x2d5ef91f38230125L    # 3.8012500734284156E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v1, 0x2d5ef9f538230125L    # 3.8016508249243773E-90

    .line 68
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5ef9f338230125L    # 3.8016470795832935E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 69
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    invoke-virtual {v1, v0}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    goto/16 :goto_e

    .line 70
    :cond_d
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef9f238230125L    # 3.8016452069127517E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 71
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v1, 0x2d5ef9d738230125L    # 3.801594644808121E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v1, 0x2d5ef9bd38230125L    # 3.801545955374032E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 72
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v1, 0x2d5ef9a838230125L    # 3.8015066292926528E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 73
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v2, 0x2d5ef99638230125L    # 3.801472921222899E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5ef87d38230125L    # 3.8009467008006316E-90

    .line 74
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    .line 75
    sget-boolean v2, Lcom/e39/ak/e39ibus/app/o1;->C5:Z

    if-eqz v2, :cond_e

    .line 76
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5ef87c38230125L    # 3.8009448281300897E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    .line 77
    :cond_e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5ef87838230125L    # 3.800937337447922E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 78
    :goto_3
    new-instance v1, Landroid/content/Intent;

    const-wide v2, 0x2d5ef87438230125L    # 3.8009298467657547E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v2, 0x2d5ef85238230125L    # 3.800866175967331E-90

    .line 79
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 80
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->d:Lcom/e39/ak/e39ibus/app/d2;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    invoke-virtual {v0, v2, v1}, Lcom/e39/ak/e39ibus/app/d2;->b(Landroid/content/Context;Landroid/content/Intent;)V

    goto/16 :goto_e

    .line 81
    :cond_f
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef82c38230125L    # 3.8007950144867396E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_4

    if-eqz v0, :cond_14

    .line 82
    :try_start_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v1, 0x2d5ef80b38230125L    # 3.8007332163588576E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 83
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v1, 0x2d5ef80138230125L    # 3.800714489653439E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_2c

    const-wide v1, 0x2d5ef8ff38230125L    # 3.8011901479710756E-90

    .line 84
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    const-wide v1, 0x2d5ef8fe38230125L    # 3.8011882753005337E-90

    .line 85
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5ef8f938230125L    # 3.8011789119478243E-90

    .line 86
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    .line 87
    invoke-virtual {v0}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_10
    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_12

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 88
    invoke-virtual {v0, v4}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_10

    const-wide v6, 0x2d5ef8f838230125L    # 3.8011770392772825E-90

    .line 89
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_11

    .line 90
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_11
    const-wide v6, 0x2d5ef8f138230125L    # 3.8011639305834893E-90

    .line 91
    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_10

    .line 92
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_4

    .line 93
    :cond_12
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->C5:Z

    if-eqz v0, :cond_13

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5ef8ef38230125L    # 3.8011601852424056E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 95
    :cond_13
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5ef8eb38230125L    # 3.801152694560238E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 96
    :goto_5
    new-instance v1, Landroid/content/Intent;

    const-wide v2, 0x2d5ef8e738230125L    # 3.8011452038780705E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v2, 0x2d5ef8bd38230125L    # 3.8010665517153117E-90

    .line 97
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 98
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->d:Lcom/e39/ak/e39ibus/app/d2;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    invoke-virtual {v0, v2, v1}, Lcom/e39/ak/e39ibus/app/d2;->b(Landroid/content/Context;Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Error; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_e

    :catch_0
    move-exception v0

    goto :goto_6

    :catch_1
    move-exception v0

    .line 99
    :goto_6
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto/16 :goto_e

    .line 100
    :cond_14
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5ef89f38230125L    # 3.8010103715990554E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v3, 0x3

    const/4 v4, 0x2

    if-eqz v0, :cond_1d

    .line 101
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v5, 0x2d5ef88038230125L    # 3.8009523188122572E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->d:Lcom/e39/ak/e39ibus/app/d2;

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/d2;->j:Z

    if-nez v0, :cond_2c

    .line 102
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v5, 0x2d5eff7f38230125L    # 3.8043062717527587E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_2c

    const v5, 0x11e1a300

    if-le v0, v5, :cond_18

    const v5, 0x23c34600

    if-le v0, v5, :cond_17

    const/high16 v5, 0x50000000

    if-le v0, v5, :cond_16

    const/high16 v6, 0x60000000

    if-le v0, v6, :cond_15

    sub-int/2addr v0, v6

    goto :goto_8

    :cond_15
    sub-int/2addr v0, v5

    goto :goto_8

    :cond_16
    const/high16 v2, 0x20000000

    goto :goto_7

    :cond_17
    const/high16 v2, 0x10000000

    :goto_7
    sub-int/2addr v0, v2

    :cond_18
    const/4 v2, 0x0

    .line 103
    :goto_8
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    if-eqz v2, :cond_1a

    .line 104
    div-int/lit16 v0, v0, 0x3e8

    .line 105
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5eff7a38230125L    # 3.8042969084000493E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 106
    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->E5:Ljava/lang/String;

    invoke-static {v1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    .line 107
    new-instance v1, Landroid/content/Intent;

    const-wide v2, 0x2d5eff7138230125L    # 3.8042800543651724E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v2, 0x2d5eff4f38230125L    # 3.8042163835667486E-90

    .line 108
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 109
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d2$a;->d:Lcom/e39/ak/e39ibus/app/d2;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    invoke-virtual {v2, v3, v1}, Lcom/e39/ak/e39ibus/app/d2;->b(Landroid/content/Context;Landroid/content/Intent;)V

    .line 110
    :cond_19
    sput-object v0, Lcom/e39/ak/e39ibus/app/o1;->E5:Ljava/lang/String;

    goto/16 :goto_e

    :cond_1a
    const v2, 0x5f5e100

    if-lt v0, v2, :cond_1b

    goto :goto_9

    :cond_1b
    const/4 v3, 0x2

    .line 111
    :goto_9
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x6

    invoke-virtual {v5, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 112
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v6, 0x2d5eff2938230125L    # 3.8041452220861573E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x4

    invoke-virtual {v5, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5eff2b38230125L    # 3.804148967427241E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    const v2, 0x7f120387

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 113
    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->E5:Ljava/lang/String;

    invoke-static {v1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1c

    .line 114
    new-instance v1, Landroid/content/Intent;

    const-wide v2, 0x2d5eff2538230125L    # 3.80413773140399E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v2, 0x2d5eff0338230125L    # 3.804074060605566E-90

    .line 115
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 116
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d2$a;->d:Lcom/e39/ak/e39ibus/app/d2;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    invoke-virtual {v2, v3, v1}, Lcom/e39/ak/e39ibus/app/d2;->b(Landroid/content/Context;Landroid/content/Intent;)V

    .line 117
    :cond_1c
    sput-object v0, Lcom/e39/ak/e39ibus/app/o1;->E5:Ljava/lang/String;

    goto/16 :goto_e

    .line 118
    :cond_1d
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v5, 0x2d5effdd38230125L    # 3.804482302783695E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 119
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v1, 0x2d5effc638230125L    # 3.804439231361232E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v1, 0x2d5effbd38230125L    # 3.804422377326355E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 120
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v1, 0x2d5effbb38230125L    # 3.8044186319852713E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5effb638230125L    # 3.804409268632562E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 121
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v1, 0x2d5effaa38230125L    # 3.8043867965860594E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 122
    new-instance v1, Landroid/content/Intent;

    const-wide v2, 0x2d5effa038230125L    # 3.8043680698806407E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v2, 0x2d5efe7e38230125L    # 3.8038249954234964E-90

    .line 123
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 124
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->d:Lcom/e39/ak/e39ibus/app/d2;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    invoke-virtual {v0, v2, v1}, Lcom/e39/ak/e39ibus/app/d2;->b(Landroid/content/Context;Landroid/content/Intent;)V

    goto/16 :goto_e

    .line 125
    :cond_1e
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v5, 0x2d5efe5838230125L    # 3.803753833942905E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 126
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5efe4038230125L    # 3.8037088898499E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 127
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5efe3538230125L    # 3.8036882904739393E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5efe2e38230125L    # 3.803675181780146E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2c

    .line 128
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5efe2938230125L    # 3.803665818427437E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5efe2238230125L    # 3.8036527097336437E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 129
    array-length v3, v0

    if-le v3, v2, :cond_20

    .line 130
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->C5:Z

    if-eqz v3, :cond_1f

    .line 131
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v1, v0, v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5efe1c38230125L    # 3.8036414737103924E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v0, v0, v2

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    .line 132
    :cond_1f
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v2, v0, v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5efe1838230125L    # 3.803633983028225E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v0, v0, v1

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    .line 133
    :cond_20
    aget-object v0, v0, v1

    .line 134
    :goto_a
    new-instance v1, Landroid/content/Intent;

    const-wide v2, 0x2d5efe1438230125L    # 3.8036264923460574E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v2, 0x2d5efef238230125L    # 3.804042225206354E-90

    .line 135
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 136
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->d:Lcom/e39/ak/e39ibus/app/d2;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    invoke-virtual {v0, v2, v1}, Lcom/e39/ak/e39ibus/app/d2;->b(Landroid/content/Context;Landroid/content/Intent;)V

    goto/16 :goto_e

    .line 137
    :cond_21
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v5, 0x2d5efecc38230125L    # 3.8039710637257628E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 138
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v5, 0x2d5efeb338230125L    # 3.803924246962216E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 139
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v5, 0x2d5efea838230125L    # 3.803903647586255E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 140
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    invoke-static {v5}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    .line 141
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    const v7, 0x7f1201c4

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x2d5efea138230125L    # 3.803890538892462E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 142
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/f1/a;->t:Z

    if-eqz v6, :cond_28

    sget v6, Lcom/e39/ak/e39ibus/app/UsbService;->L:I

    if-eq v6, v0, :cond_28

    .line 143
    sget-boolean v6, Lcom/e39/ak/e39ibus/app/u1;->e:Z

    if-nez v6, :cond_27

    .line 144
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 145
    new-instance v6, Lcom/e39/ak/e39ibus/app/y1;

    iget-object v7, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    invoke-direct {v6, v7}, Lcom/e39/ak/e39ibus/app/y1;-><init>(Landroid/content/Context;)V

    .line 146
    sget v7, Lcom/e39/ak/e39ibus/app/UsbService;->L:I

    if-le v0, v7, :cond_22

    const-wide v3, 0x2d5efea338230125L    # 3.803894284233546E-90

    .line 147
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5efe9438230125L    # 3.8038661941754176E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    invoke-static {v5, v1}, Lcom/e39/ak/e39ibus/app/f1/a;->b(IZ)[I

    move-result-object v0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 149
    new-instance v0, Landroid/content/Intent;

    const-wide v3, 0x2d5efd6a38230125L    # 3.8033081383539383E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v3, 0x2d5efd5238230125L    # 3.8032631942609333E-90

    .line 150
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x119

    .line 151
    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 152
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 153
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->d:Lcom/e39/ak/e39ibus/app/d2;

    const/16 v1, 0x33

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    invoke-virtual {v6, v1, v3, v2}, Lcom/e39/ak/e39ibus/app/y1;->a(ILandroid/content/Context;Z)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    invoke-virtual {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/d2;->d(Ljava/lang/String;Landroid/content/Context;)V

    return-void

    :cond_22
    const-wide v7, 0x2d5efd4a38230125L    # 3.8032482128965983E-90

    .line 154
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v7, 0x2d5efd3f38230125L    # 3.8032276135206376E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    sget v0, Lcom/e39/ak/e39ibus/app/f1/a;->g:I

    const/16 v7, 0x57

    const/4 v8, 0x7

    if-ne v0, v7, :cond_26

    const/4 v0, 0x5

    if-ne v5, v0, :cond_23

    const/4 v3, 0x2

    goto :goto_b

    :cond_23
    if-ne v5, v4, :cond_24

    const/4 v3, 0x1

    goto :goto_b

    :cond_24
    if-ne v5, v8, :cond_25

    goto :goto_b

    :cond_25
    const/16 v0, 0xa

    if-ne v5, v0, :cond_26

    const/4 v3, 0x7

    goto :goto_b

    :cond_26
    move v3, v5

    .line 156
    :goto_b
    invoke-static {v3, v2}, Lcom/e39/ak/e39ibus/app/f1/a;->b(IZ)[I

    move-result-object v0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 157
    new-instance v0, Landroid/content/Intent;

    const-wide v3, 0x2d5efd1338230125L    # 3.803145216016795E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v3, 0x2d5efdfb38230125L    # 3.8035796755825105E-90

    .line 158
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x111

    .line 159
    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 160
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 161
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->d:Lcom/e39/ak/e39ibus/app/d2;

    const/16 v1, 0x32

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    invoke-virtual {v6, v1, v3, v2}, Lcom/e39/ak/e39ibus/app/y1;->a(ILandroid/content/Context;Z)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    invoke-virtual {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/d2;->d(Ljava/lang/String;Landroid/content/Context;)V

    return-void

    .line 162
    :cond_27
    sput v0, Lcom/e39/ak/e39ibus/app/UsbService;->L:I

    .line 163
    :cond_28
    sget-boolean v3, Lcom/e39/ak/e39ibus/app/o1;->W4:Z

    if-eqz v3, :cond_2c

    sget-boolean v3, Lcom/e39/ak/e39ibus/app/f1/a;->t:Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/lang/Error; {:try_start_2 .. :try_end_2} :catch_4

    if-nez v3, :cond_2c

    .line 164
    :try_start_3
    sget v3, Lcom/e39/ak/e39ibus/app/UsbService;->L:I

    if-le v0, v3, :cond_29

    .line 165
    invoke-static {v0, v2}, Lcom/e39/ak/e39ibus/app/o1;->C(IZ)V

    goto :goto_c

    .line 166
    :cond_29
    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/o1;->C(IZ)V

    .line 167
    :goto_c
    sput v0, Lcom/e39/ak/e39ibus/app/UsbService;->L:I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/Error; {:try_start_3 .. :try_end_3} :catch_4

    goto/16 :goto_e

    :catch_2
    move-exception v0

    .line 168
    :try_start_4
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_e

    .line 169
    :cond_2a
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x2d5efdf338230125L    # 3.8035646942181755E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_5
    .catch Ljava/lang/Error; {:try_start_4 .. :try_end_4} :catch_4

    if-eqz v0, :cond_2c

    .line 170
    :try_start_5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5efdcb38230125L    # 3.8034897873965004E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5efdbe38230125L    # 3.803465442679456E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5efdb038230125L    # 3.8034392252918697E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5efda638230125L    # 3.803420498586451E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 171
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v3, 0x2d5efd9538230125L    # 3.803388663187239E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 172
    new-instance v0, Lcom/e39/ak/e39ibus/app/x0;

    invoke-direct {v0}, Lcom/e39/ak/e39ibus/app/x0;-><init>()V

    .line 173
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5efd8b38230125L    # 3.8033699364818203E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v5, 0x2d5efc7d38230125L    # 3.8028643154355135E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v0, v3, v4}, Lcom/e39/ak/e39ibus/app/x0;->c(II)Ljava/lang/String;

    move-result-object v0

    .line 174
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/d2$a;->b:Landroid/content/Intent;

    const-wide v4, 0x2d5efc7038230125L    # 3.802839970718469E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2b

    .line 175
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5efc6738230125L    # 3.8028231166835922E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 176
    :cond_2b
    new-instance v1, Landroid/content/Intent;

    const-wide v3, 0x2d5efc6238230125L    # 3.802813753330883E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v3, 0x2d5efc3838230125L    # 3.802735101168124E-90

    .line 177
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-wide v3, 0x2d5efc1a38230125L    # 3.8026789210518677E-90

    .line 178
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 179
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$a;->d:Lcom/e39/ak/e39ibus/app/d2;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d2$a;->c:Landroid/content/Context;

    invoke-virtual {v0, v2, v1}, Lcom/e39/ak/e39ibus/app/d2;->b(Landroid/content/Context;Landroid/content/Intent;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3
    .catch Ljava/lang/Error; {:try_start_5 .. :try_end_5} :catch_4

    goto :goto_e

    :catch_3
    const-wide v0, 0x2d5efcf238230125L    # 3.803083417888913E-90

    .line 180
    :try_start_6
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5efce738230125L    # 3.8030628185129525E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_5
    .catch Ljava/lang/Error; {:try_start_6 .. :try_end_6} :catch_4

    goto :goto_e

    :catch_4
    move-exception v0

    goto :goto_d

    :catch_5
    move-exception v0

    .line 181
    :goto_d
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2c
    :goto_e
    return-void
.end method

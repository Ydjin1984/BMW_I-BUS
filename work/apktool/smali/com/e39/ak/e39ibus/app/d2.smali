.class public Lcom/e39/ak/e39ibus/app/d2;
.super Landroid/content/BroadcastReceiver;
.source "Musicreceiver.java"


# static fields
.field public static a:Ljava/lang/String;

.field public static b:Z

.field static c:I


# instance fields
.field private final d:Ljava/lang/String;

.field private final e:Ljava/lang/String;

.field private final f:Ljava/lang/String;

.field private final g:Ljava/lang/String;

.field private final h:Ljava/lang/String;

.field private final i:Ljava/lang/String;

.field j:Z

.field private final k:Ljava/lang/String;

.field private final l:Ljava/lang/String;

.field private final m:Ljava/lang/String;

.field private final n:Ljava/lang/String;

.field private final o:Ljava/lang/String;

.field p:Z

.field q:Lcom/e39/ak/e39ibus/app/e1;

.field r:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0x2d5e01be38230125L    # 3.6826557206818948E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/d2;->a:Ljava/lang/String;

    const/4 v0, 0x0

    .line 2
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/d2;->b:Z

    .line 3
    sput v0, Lcom/e39/ak/e39ibus/app/d2;->c:I

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 1
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const-wide v0, 0x2d5efcd438230125L    # 3.803027237772657E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/d2;->d:Ljava/lang/String;

    const-wide v0, 0x2d5efcb638230125L    # 3.8029710576564005E-90

    .line 3
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/d2;->e:Ljava/lang/String;

    const-wide v0, 0x2d5efc8f38230125L    # 3.8028980235052673E-90

    .line 4
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/d2;->f:Ljava/lang/String;

    const-wide v0, 0x2d5e037038230125L    # 3.6834684596970693E-90

    .line 5
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/d2;->g:Ljava/lang/String;

    const-wide v0, 0x2d5e035538230125L    # 3.6834178975924386E-90

    .line 6
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/d2;->h:Ljava/lang/String;

    const-wide v0, 0x2d5e033838230125L    # 3.6833635901467242E-90

    .line 7
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/d2;->i:Ljava/lang/String;

    const/4 v0, 0x0

    .line 8
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d2;->j:Z

    const-wide v1, 0x2d5e032e38230125L    # 3.6833448634413054E-90

    .line 9
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/d2;->k:Ljava/lang/String;

    const-wide v1, 0x2d5e031338230125L    # 3.6832943013366748E-90

    .line 10
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/d2;->l:Ljava/lang/String;

    const-wide v1, 0x2d5e03fb38230125L    # 3.68372876090239E-90

    .line 11
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/d2;->m:Ljava/lang/String;

    const-wide v1, 0x2d5e03d638230125L    # 3.6836594720923408E-90

    .line 12
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/d2;->n:Ljava/lang/String;

    const-wide v1, 0x2d5e03b338230125L    # 3.683593928623375E-90

    .line 13
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/d2;->o:Ljava/lang/String;

    .line 14
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d2;->p:Z

    .line 15
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/d2;->r:Z

    return-void
.end method

.method static a(Ljava/lang/String;)V
    .locals 4

    .line 1
    sget v0, Lcom/e39/ak/e39ibus/app/d2;->c:I

    const/4 v1, 0x0

    .line 2
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x13

    if-ge v1, v2, :cond_2

    .line 3
    sget v2, Lcom/e39/ak/e39ibus/app/d2;->c:I

    if-eq v2, v0, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v2, v1, 0x14

    .line 4
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/o1;->b(Ljava/lang/String;)V

    if-nez v1, :cond_1

    .line 5
    :try_start_0
    sget v2, Lcom/e39/ak/e39ibus/app/o1;->T:I

    add-int/lit16 v2, v2, 0x1f4

    int-to-long v2, v2

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 6
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_1

    .line 7
    :cond_1
    :try_start_1
    sget v2, Lcom/e39/ak/e39ibus/app/o1;->T:I

    int-to-long v2, v2

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v2

    .line 8
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    return-void
.end method


# virtual methods
.method b(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 7

    const-wide v0, 0x2d5e012a38230125L    # 3.682378565441697E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e010438230125L    # 3.6823074039611057E-90

    .line 2
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide v1, 0x2d5e01f938230125L    # 3.6827662082438655E-90

    .line 3
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-wide v1, 0x2d5e01f638230125L    # 3.68276059023224E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-wide v1, 0x2d5e01e938230125L    # 3.6827362455151955E-90

    .line 4
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v3, 0x2d5e01de38230125L    # 3.682715646139235E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5e01d438230125L    # 3.682696919433816E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {p2, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5e01cf38230125L    # 3.6826875560811067E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5e01c138230125L    # 3.6826613386935204E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    if-eqz v0, :cond_3

    .line 5
    sget-object v1, Lcom/e39/ak/e39ibus/app/d2;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 6
    sput-object v0, Lcom/e39/ak/e39ibus/app/d2;->a:Ljava/lang/String;

    .line 7
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v1

    invoke-virtual {v1, p2}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    .line 8
    :try_start_0
    sget-boolean p2, Lcom/e39/ak/e39ibus/app/o1;->B5:Z

    if-eqz p2, :cond_2

    sget-boolean p2, Lcom/e39/ak/e39ibus/app/j2/e;->e0:Z

    if-eqz p2, :cond_1

    sget-boolean p2, Lcom/e39/ak/e39ibus/app/o1;->e1:Z

    if-nez p2, :cond_2

    :cond_1
    sget-boolean p2, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->b:Z

    if-nez p2, :cond_2

    .line 9
    new-instance p2, Ljava/lang/Thread;

    new-instance v1, Lcom/e39/ak/e39ibus/app/d2$b;

    invoke-direct {v1, p0, v0}, Lcom/e39/ak/e39ibus/app/d2$b;-><init>(Lcom/e39/ak/e39ibus/app/d2;Ljava/lang/String;)V

    invoke-direct {p2, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 10
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 11
    :cond_2
    sget-boolean p2, Lcom/e39/ak/e39ibus/app/o1;->m1:Z

    if-eqz p2, :cond_3

    sget-boolean p2, Lcom/e39/ak/e39ibus/app/o1;->t:Z

    if-nez p2, :cond_3

    .line 12
    invoke-virtual {p0, v0, p1}, Lcom/e39/ak/e39ibus/app/d2;->d(Ljava/lang/String;Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 13
    :goto_0
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_3
    :goto_1
    return-void
.end method

.method public c()Landroid/content/IntentFilter;
    .locals 3

    .line 1
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-wide v1, 0x2d5e039138230125L    # 3.6835302578249513E-90

    .line 2
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e027338230125L    # 3.6829946740499745E-90

    .line 3
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e024838230125L    # 3.6829141492166738E-90

    .line 4
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e022d38230125L    # 3.682863587112043E-90

    .line 5
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e021638230125L    # 3.68282051568958E-90

    .line 6
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e02fb38230125L    # 3.6832493572436697E-90

    .line 7
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e02e338230125L    # 3.6832044131506647E-90

    .line 8
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e02c138230125L    # 3.683140742352241E-90

    .line 9
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e02a438230125L    # 3.6830864349065264E-90

    .line 10
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e028338230125L    # 3.6830246367786445E-90

    .line 11
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e015c38230125L    # 3.682472198968791E-90

    .line 12
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-wide v1, 0x2d5e013438230125L    # 3.6823972921471157E-90

    .line 13
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    return-object v0
.end method

.method d(Ljava/lang/String;Landroid/content/Context;)V
    .locals 1

    .line 1
    new-instance v0, Lcom/e39/ak/e39ibus/app/d2$c;

    invoke-direct {v0, p0, p2, p1}, Lcom/e39/ak/e39ibus/app/d2$c;-><init>(Lcom/e39/ak/e39ibus/app/d2;Landroid/content/Context;Ljava/lang/String;)V

    .line 2
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/e39/ak/e39ibus/app/d2$a;

    invoke-direct {v1, p0, p2, p1}, Lcom/e39/ak/e39ibus/app/d2$a;-><init>(Lcom/e39/ak/e39ibus/app/d2;Landroid/content/Intent;Landroid/content/Context;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

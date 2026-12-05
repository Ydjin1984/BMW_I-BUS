.class public final Lorg/acra/c/b;
.super Ljava/lang/Object;
.source "LastActivityManager.kt"


# instance fields
.field private final a:Lorg/acra/d/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/acra/d/a<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private final b:Ljava/util/concurrent/locks/ReentrantLock;

.field private final c:Ljava/util/concurrent/locks/Condition;


# direct methods
.method public constructor <init>(Landroid/app/Application;)V
    .locals 1

    const-string v0, "application"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Lorg/acra/d/a;

    invoke-direct {v0}, Lorg/acra/d/a;-><init>()V

    iput-object v0, p0, Lorg/acra/c/b;->a:Lorg/acra/d/a;

    .line 3
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lorg/acra/c/b;->b:Ljava/util/concurrent/locks/ReentrantLock;

    .line 4
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->newCondition()Ljava/util/concurrent/locks/Condition;

    move-result-object v0

    iput-object v0, p0, Lorg/acra/c/b;->c:Ljava/util/concurrent/locks/Condition;

    .line 5
    new-instance v0, Lorg/acra/c/b$a;

    invoke-direct {v0, p0}, Lorg/acra/c/b$a;-><init>(Lorg/acra/c/b;)V

    invoke-virtual {p1, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method

.method public static final synthetic a(Lorg/acra/c/b;)Lorg/acra/d/a;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/acra/c/b;->a:Lorg/acra/d/a;

    return-object p0
.end method

.method public static final synthetic b(Lorg/acra/c/b;)Ljava/util/concurrent/locks/Condition;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/acra/c/b;->c:Ljava/util/concurrent/locks/Condition;

    return-object p0
.end method

.method public static final synthetic c(Lorg/acra/c/b;)Ljava/util/concurrent/locks/ReentrantLock;
    .locals 0

    .line 1
    iget-object p0, p0, Lorg/acra/c/b;->b:Ljava/util/concurrent/locks/ReentrantLock;

    return-object p0
.end method


# virtual methods
.method public final d()V
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/acra/c/b;->a:Lorg/acra/d/a;

    invoke-virtual {v0}, Lorg/acra/d/a;->clear()V

    return-void
.end method

.method public final e()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/acra/c/b;->a:Lorg/acra/d/a;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public final f(I)V
    .locals 10

    .line 1
    iget-object v0, p0, Lorg/acra/c/b;->b:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 2
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    move-wide v3, v1

    .line 3
    :goto_0
    iget-object v5, p0, Lorg/acra/c/b;->a:Lorg/acra/d/a;

    invoke-virtual {v5}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_0

    int-to-long v5, p1

    add-long v7, v1, v5

    cmp-long v9, v7, v3

    if-lez v9, :cond_0

    .line 4
    iget-object v7, p0, Lorg/acra/c/b;->c:Ljava/util/concurrent/locks/Condition;

    sub-long v3, v1, v3

    add-long/2addr v3, v5

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v7, v3, v4, v5}, Ljava/util/concurrent/locks/Condition;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    goto :goto_0

    .line 6
    :cond_0
    sget-object p1, Le/o;->a:Le/o;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_0
    move-exception p1

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

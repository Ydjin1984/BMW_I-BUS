.class public Lcom/e39/ak/e39ibus/app/f3/b;
.super Ljava/lang/Object;
.source "CarManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/f3/b$a;
    }
.end annotation


# instance fields
.field private a:Lcom/e39/ak/e39ibus/app/f3/a;

.field private b:Lcom/e39/ak/e39ibus/app/f3/d;

.field private c:Landroid/os/Handler;

.field private d:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Lcom/e39/ak/e39ibus/app/f3/b$a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/f3/b$a;-><init>(Lcom/e39/ak/e39ibus/app/f3/b;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/b;->a:Lcom/e39/ak/e39ibus/app/f3/a;

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/b;->b:Lcom/e39/ak/e39ibus/app/f3/d;

    if-nez v0, :cond_0

    .line 4
    invoke-static {}, Lcom/e39/ak/e39ibus/app/f3/b;->e()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/f3/d$a;->w(Landroid/os/IBinder;)Lcom/e39/ak/e39ibus/app/f3/d;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/b;->b:Lcom/e39/ak/e39ibus/app/f3/d;

    :cond_0
    return-void
.end method

.method static synthetic a(Lcom/e39/ak/e39ibus/app/f3/b;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/f3/b;->d:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic b(Lcom/e39/ak/e39ibus/app/f3/b;)Landroid/os/Handler;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/f3/b;->c:Landroid/os/Handler;

    return-object p0
.end method

.method private static e()Landroid/os/IBinder;
    .locals 6

    :try_start_0
    const-string v0, "android.os.ServiceManager"

    .line 1
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getService"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    .line 2
    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    if-eqz v1, :cond_0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "carservice"

    aput-object v3, v2, v5

    .line 3
    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_0

    :catch_2
    move-exception v0

    goto :goto_0

    :catch_3
    move-exception v0

    .line 4
    :goto_0
    invoke-virtual {v0}, Ljava/lang/ReflectiveOperationException;->printStackTrace()V

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public c(Landroid/os/Handler;Ljava/lang/String;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/b;->c:Landroid/os/Handler;

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 2
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f3/b;->c:Landroid/os/Handler;

    .line 3
    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/f3/b;->d:Ljava/lang/String;

    .line 4
    :try_start_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f3/b;->b:Lcom/e39/ak/e39ibus/app/f3/d;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/f3/b;->a:Lcom/e39/ak/e39ibus/app/f3/a;

    invoke-interface {p1, p2}, Lcom/e39/ak/e39ibus/app/f3/d;->k(Lcom/e39/ak/e39ibus/app/f3/c;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public d(Ljava/lang/String;)Z
    .locals 1

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/b;->b:Lcom/e39/ak/e39ibus/app/f3/d;

    invoke-interface {v0, p1}, Lcom/e39/ak/e39ibus/app/f3/d;->e(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method public f(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/b;->b:Lcom/e39/ak/e39ibus/app/f3/d;

    invoke-interface {v0, p1}, Lcom/e39/ak/e39ibus/app/f3/d;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public g(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/b;->b:Lcom/e39/ak/e39ibus/app/f3/d;

    invoke-interface {v0, p1}, Lcom/e39/ak/e39ibus/app/f3/d;->o(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public h(Ljava/lang/String;)V
    .locals 1

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/b;->b:Lcom/e39/ak/e39ibus/app/f3/d;

    invoke-interface {v0, p1}, Lcom/e39/ak/e39ibus/app/f3/d;->g(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

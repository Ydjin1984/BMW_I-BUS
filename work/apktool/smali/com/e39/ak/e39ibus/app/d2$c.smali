.class Lcom/e39/ak/e39ibus/app/d2$c;
.super Ljava/lang/Thread;
.source "Musicreceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/d2;->d(Ljava/lang/String;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/content/Context;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/e39/ak/e39ibus/app/d2;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/d2;Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d2$c;->d:Lcom/e39/ak/e39ibus/app/d2;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/d2$c;->b:Landroid/content/Context;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/d2$c;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    .line 2
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$c;->d:Lcom/e39/ak/e39ibus/app/d2;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/d2;->q:Lcom/e39/ak/e39ibus/app/e1;

    if-nez v1, :cond_0

    .line 4
    new-instance v1, Lcom/e39/ak/e39ibus/app/e1;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/d2$c;->b:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/d2;->q:Lcom/e39/ak/e39ibus/app/e1;

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$c;->c:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$c;->d:Lcom/e39/ak/e39ibus/app/d2;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/d2;->q:Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/e1;->a()V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$c;->d:Lcom/e39/ak/e39ibus/app/d2;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/d2;->q:Lcom/e39/ak/e39ibus/app/e1;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/d2$c;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    .line 8
    :cond_1
    invoke-static {}, Landroid/os/Looper;->loop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 9
    :goto_0
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    return-void
.end method

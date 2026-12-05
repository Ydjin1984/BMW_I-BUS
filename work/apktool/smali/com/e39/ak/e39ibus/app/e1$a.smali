.class Lcom/e39/ak/e39ibus/app/e1$a;
.super Ljava/lang/Thread;
.source "CustomToast.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/e1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/e1;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/e1$a;->c:Lcom/e39/ak/e39ibus/app/e1;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/e1$a;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/e1$a;->c:Lcom/e39/ak/e39ibus/app/e1;

    new-instance v1, Lcom/e39/ak/e39ibus/app/e1;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/e1$a;->c:Lcom/e39/ak/e39ibus/app/e1;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/e1;->a:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/e1;->c:Lcom/e39/ak/e39ibus/app/e1;

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/e1$a;->c:Lcom/e39/ak/e39ibus/app/e1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/e1;->c:Lcom/e39/ak/e39ibus/app/e1;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/e1$a;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/e1;->d(Ljava/lang/String;)V

    .line 4
    invoke-static {}, Landroid/os/Looper;->loop()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 5
    invoke-virtual {v0}, Ljava/lang/RuntimeException;->printStackTrace()V

    :goto_0
    return-void
.end method

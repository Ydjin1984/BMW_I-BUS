.class Lcom/e39/ak/e39ibus/app/x2$b$c;
.super Ljava/lang/Object;
.source "TabFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/x2$b;->c(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/x2$b;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/x2$b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/x2$b$c;->b:Lcom/e39/ak/e39ibus/app/x2$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->M()V

    const-wide/16 v0, 0xc8

    .line 2
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 3
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 4
    :goto_0
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->c1()[I

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 5
    :try_start_1
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 6
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 7
    :goto_1
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->d1()[I

    move-result-object v0

    invoke-static {v0, v3}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    return-void
.end method

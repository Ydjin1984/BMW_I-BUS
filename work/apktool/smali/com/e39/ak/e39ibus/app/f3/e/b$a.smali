.class Lcom/e39/ak/e39ibus/app/f3/e/b$a;
.super Ljava/lang/Object;
.source "CameraManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/f3/e/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/f3/e/b;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/f3/e/b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f3/e/b$a;->b:Lcom/e39/ak/e39ibus/app/f3/e/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b$a;->b:Lcom/e39/ak/e39ibus/app/f3/e/b;

    .line 2
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/f3/e/b;->c(Lcom/e39/ak/e39ibus/app/f3/e/b;)I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/f3/e/b;->d(Lcom/e39/ak/e39ibus/app/f3/e/b;I)I

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b$a;->b:Lcom/e39/ak/e39ibus/app/f3/e/b;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/f3/e/b;->c(Lcom/e39/ak/e39ibus/app/f3/e/b;)I

    move-result v1

    const/16 v3, 0x14

    if-ne v1, v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-static {v0, v2}, Lcom/e39/ak/e39ibus/app/f3/e/b;->e(Lcom/e39/ak/e39ibus/app/f3/e/b;Z)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b$a;->b:Lcom/e39/ak/e39ibus/app/f3/e/b;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/f3/e/b;->c(Lcom/e39/ak/e39ibus/app/f3/e/b;)I

    move-result v0

    if-ge v0, v3, :cond_1

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f3/e/b$a;->b:Lcom/e39/ak/e39ibus/app/f3/e/b;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/f3/e/b;->f(Lcom/e39/ak/e39ibus/app/f3/e/b;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

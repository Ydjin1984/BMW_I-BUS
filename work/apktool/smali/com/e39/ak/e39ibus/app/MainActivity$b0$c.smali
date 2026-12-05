.class Lcom/e39/ak/e39ibus/app/MainActivity$b0$c;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/MainActivity$b0;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/MainActivity$b0;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$c;->b:Lcom/e39/ak/e39ibus/app/MainActivity$b0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$c;->b:Lcom/e39/ak/e39ibus/app/MainActivity$b0;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$c;->b:Lcom/e39/ak/e39ibus/app/MainActivity$b0;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/MainActivity;->h0()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

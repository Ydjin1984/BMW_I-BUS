.class Lcom/e39/ak/e39ibus/app/MainActivity$c0;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/MainActivity;->s0()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$c0;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/MainActivity;->H:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$c0;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$c0;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/MainActivity;->k0()V

    const/4 v0, 0x1

    .line 3
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/MainActivity;->H:Z

    :cond_0
    return-void
.end method

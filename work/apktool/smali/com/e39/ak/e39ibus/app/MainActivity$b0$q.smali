.class Lcom/e39/ak/e39ibus/app/MainActivity$b0$q;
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
.field final synthetic b:I

.field final synthetic c:Lcom/e39/ak/e39ibus/app/MainActivity$b0;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity$b0;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$q;->c:Lcom/e39/ak/e39ibus/app/MainActivity$b0;

    iput p2, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$q;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1
    new-instance v0, Lcom/e39/ak/e39ibus/app/y1;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$q;->c:Lcom/e39/ak/e39ibus/app/MainActivity$b0;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/e39/ak/e39ibus/app/y1;-><init>(Landroid/content/Context;)V

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$q;->c:Lcom/e39/ak/e39ibus/app/MainActivity$b0;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/MainActivity$b0;->c:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/MainActivity;->X:Lcom/e39/ak/e39ibus/app/e1;

    iget v3, p0, Lcom/e39/ak/e39ibus/app/MainActivity$b0$q;->b:I

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v1, v4}, Lcom/e39/ak/e39ibus/app/y1;->a(ILandroid/content/Context;Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    return-void
.end method

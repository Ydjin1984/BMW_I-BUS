.class Lcom/e39/ak/e39ibus/app/p028/c$a;
.super Ljava/lang/Object;
.source "c.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/p028/c;-><init>(Landroid/content/Context;Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/content/Context;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/p028/c;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/p028/c;Landroid/content/Context;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/c$a;->c:Lcom/e39/ak/e39ibus/app/p028/c;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/c$a;->b:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$a;->c:Lcom/e39/ak/e39ibus/app/p028/c;

    new-instance v1, Lcom/e39/ak/e39ibus/app/e1;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/c$a;->b:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/p028/c;->f:Lcom/e39/ak/e39ibus/app/e1;

    return-void
.end method

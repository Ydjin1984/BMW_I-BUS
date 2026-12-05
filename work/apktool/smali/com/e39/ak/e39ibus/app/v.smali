.class public final synthetic Lcom/e39/ak/e39ibus/app/v;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic b:Landroid/content/Intent;

.field public final synthetic c:Lcom/e39/ak/e39ibus/app/u2;

.field public final synthetic d:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Intent;Lcom/e39/ak/e39ibus/app/u2;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/v;->b:Landroid/content/Intent;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/v;->c:Lcom/e39/ak/e39ibus/app/u2;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/v;->d:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/v;->b:Landroid/content/Intent;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/v;->c:Lcom/e39/ak/e39ibus/app/u2;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/v;->d:Landroid/content/Context;

    invoke-static {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/u2$a;->a(Landroid/content/Intent;Lcom/e39/ak/e39ibus/app/u2;Landroid/content/Context;)V

    return-void
.end method

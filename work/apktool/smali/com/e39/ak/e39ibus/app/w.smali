.class public final synthetic Lcom/e39/ak/e39ibus/app/w;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic b:Landroid/content/Intent;

.field public final synthetic c:Le/t/d/r;

.field public final synthetic d:Lcom/e39/ak/e39ibus/app/u2;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Intent;Le/t/d/r;Lcom/e39/ak/e39ibus/app/u2;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/w;->b:Landroid/content/Intent;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/w;->c:Le/t/d/r;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/w;->d:Lcom/e39/ak/e39ibus/app/u2;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/w;->b:Landroid/content/Intent;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/w;->c:Le/t/d/r;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/w;->d:Lcom/e39/ak/e39ibus/app/u2;

    invoke-static {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/u2$a;->b(Landroid/content/Intent;Le/t/d/r;Lcom/e39/ak/e39ibus/app/u2;)V

    return-void
.end method

.class Lcom/e39/ak/e39ibus/app/s0$e$a$a$b;
.super Ljava/lang/Object;
.source "ActiveLights.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/s0$e$a$a;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/s0$e$a$a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/s0$e$a$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/s0$e$a$a$b;->b:Lcom/e39/ak/e39ibus/app/s0$e$a$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/s0$e$a$a$b;->b:Lcom/e39/ak/e39ibus/app/s0$e$a$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/s0$e$a$a;->b:Lcom/e39/ak/e39ibus/app/s0$e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/s0$e$a;->b:Lcom/e39/ak/e39ibus/app/s0$e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/s0$e;->a:Landroid/view/View;

    const v1, 0x7f09022d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/s0$e$a$a$b;->b:Lcom/e39/ak/e39ibus/app/s0$e$a$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/s0$e$a$a;->b:Lcom/e39/ak/e39ibus/app/s0$e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/s0$e$a;->b:Lcom/e39/ak/e39ibus/app/s0$e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/s0$e;->a:Landroid/view/View;

    const v2, 0x7f09022c

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/s0$e$a$a$b;->b:Lcom/e39/ak/e39ibus/app/s0$e$a$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/s0$e$a$a;->b:Lcom/e39/ak/e39ibus/app/s0$e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/s0$e$a;->b:Lcom/e39/ak/e39ibus/app/s0$e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/s0$e;->a:Landroid/view/View;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

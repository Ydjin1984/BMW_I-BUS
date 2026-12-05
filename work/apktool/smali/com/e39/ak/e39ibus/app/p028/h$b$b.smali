.class Lcom/e39/ak/e39ibus/app/p028/h$b$b;
.super Ljava/lang/Object;
.source "UpdateCheck.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/p028/h$b;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/p028/h$b;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/p028/h$b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h$b$b;->b:Lcom/e39/ak/e39ibus/app/p028/h$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1
    new-instance p1, Lcom/e39/ak/e39ibus/app/p2/a;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/h$b$b;->b:Lcom/e39/ak/e39ibus/app/p028/h$b;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/h;->e:Landroid/app/Activity;

    invoke-direct {p1, p2}, Lcom/e39/ak/e39ibus/app/p2/a;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p2/a;->c()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2
    new-instance p1, Lcom/e39/ak/e39ibus/app/t0;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/h$b$b;->b:Lcom/e39/ak/e39ibus/app/p028/h$b;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-direct {p1, p2}, Lcom/e39/ak/e39ibus/app/t0;-><init>(Landroid/content/Context;)V

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/String;

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/h$b$b;->b:Lcom/e39/ak/e39ibus/app/p028/h$b;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/p028/h;->a:Ljava/lang/String;

    aput-object v1, p2, v0

    invoke-virtual {p1, p2}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_0
    return-void
.end method

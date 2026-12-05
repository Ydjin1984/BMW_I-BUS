.class final Lcom/e39/ak/e39ibus/app/d$c;
.super Landroid/os/AsyncTask;
.source "d.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/d;


# direct methods
.method public constructor <init>(Lcom/e39/ak/e39ibus/app/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d$c;->a:Lcom/e39/ak/e39ibus/app/d;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs a([Ljava/lang/Void;)Ljava/lang/Boolean;
    .locals 2

    const-wide v0, 0x2d5e653d38230125L    # 3.7303545120540408E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/d$c;->a:Lcom/e39/ak/e39ibus/app/d;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/d;->f()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected b(Ljava/lang/Boolean;)V
    .locals 3

    .line 1
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    const-wide v0, 0x2d5e653e38230125L    # 3.7303563847245826E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/d$c;->a:Lcom/e39/ak/e39ibus/app/d;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/d;->a(Lcom/e39/ak/e39ibus/app/d;)Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object p1

    new-instance v0, Landroid/content/Intent;

    const-wide v1, 0x2d5e652d38230125L    # 3.7303245493253707E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    return-void
.end method

.method public bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/d$c;->a([Ljava/lang/Void;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/d$c;->b(Ljava/lang/Boolean;)V

    return-void
.end method

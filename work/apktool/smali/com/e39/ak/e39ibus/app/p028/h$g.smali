.class final Lcom/e39/ak/e39ibus/app/p028/h$g;
.super Landroid/os/AsyncTask;
.source "UpdateCheck.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/p028/h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "g"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field private a:Lcom/e39/ak/e39ibus/app/p028/b;

.field final synthetic b:Lcom/e39/ak/e39ibus/app/p028/h;


# direct methods
.method private constructor <init>(Lcom/e39/ak/e39ibus/app/p028/h;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h$g;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/e39/ak/e39ibus/app/p028/h;Lcom/e39/ak/e39ibus/app/p028/h$a;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/p028/h$g;-><init>(Lcom/e39/ak/e39ibus/app/p028/h;)V

    return-void
.end method


# virtual methods
.method protected varargs a([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 9

    .line 1
    new-instance p1, Lcom/e39/ak/e39ibus/app/p028/d;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/h$g;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/h;->a(Lcom/e39/ak/e39ibus/app/p028/h;)Ljava/lang/String;

    move-result-object v1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/h$g;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/h;->b(Lcom/e39/ak/e39ibus/app/p028/h;)Ljava/lang/String;

    move-result-object v2

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/h$g;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/h;->c(Lcom/e39/ak/e39ibus/app/p028/h;)I

    move-result v3

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/h$g;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/h;->d(Lcom/e39/ak/e39ibus/app/p028/h;)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5e38ed38230125L    # 3.7091109374269894E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x2d5e38ec38230125L    # 3.7091090647564476E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x2d5e38ef38230125L    # 3.709114682768073E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/h$g;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-boolean v8, v0, Lcom/e39/ak/e39ibus/app/p028/h;->h:Z

    move-object v0, p1

    invoke-direct/range {v0 .. v8}, Lcom/e39/ak/e39ibus/app/p028/d;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/h$g;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/p028/h;->e:Landroid/app/Activity;

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/p028/d;->c(Landroid/app/Activity;)Lcom/e39/ak/e39ibus/app/p028/b;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h$g;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    const/4 p1, 0x0

    return-object p1
.end method

.method protected b(Ljava/lang/Void;)V
    .locals 3

    .line 1
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h$g;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p028/b;->g()I

    move-result p1

    sget v0, Lcom/e39/ak/e39ibus/app/p028/f;->t:I

    if-ne p1, v0, :cond_0

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h$g;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/h$g;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-static {p1, v0}, Lcom/e39/ak/e39ibus/app/p028/h;->e(Lcom/e39/ak/e39ibus/app/p028/h;Lcom/e39/ak/e39ibus/app/p028/b;)V

    goto :goto_0

    .line 4
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h$g;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p028/b;->g()I

    move-result p1

    sget v0, Lcom/e39/ak/e39ibus/app/p028/f;->u:I

    const/4 v1, 0x0

    if-ne p1, v0, :cond_2

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h$g;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-boolean v0, p1, Lcom/e39/ak/e39ibus/app/p028/h;->b:Z

    if-nez v0, :cond_1

    .line 6
    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    const v2, 0x7f120332

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/p028/h;->k(Ljava/lang/String;)V

    .line 7
    :cond_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h$g;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iput-boolean v1, p1, Lcom/e39/ak/e39ibus/app/p028/h;->b:Z

    goto :goto_0

    .line 8
    :cond_2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h$g;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-boolean v0, p1, Lcom/e39/ak/e39ibus/app/p028/h;->b:Z

    if-nez v0, :cond_3

    .line 9
    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    const v2, 0x7f120096

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/p028/h;->k(Ljava/lang/String;)V

    .line 10
    :cond_3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h$g;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iput-boolean v1, p1, Lcom/e39/ak/e39ibus/app/p028/h;->b:Z

    :goto_0
    return-void
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/p028/h$g;->a([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/p028/h$g;->b(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 0

    .line 1
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    return-void
.end method

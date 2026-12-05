.class final Lcom/e39/ak/e39ibus/app/p028/e$h;
.super Landroid/os/AsyncTask;
.source "FirmwareUpdateCheck.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/p028/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "h"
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

.field final synthetic b:Lcom/e39/ak/e39ibus/app/p028/e;


# direct methods
.method private constructor <init>(Lcom/e39/ak/e39ibus/app/p028/e;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e$h;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/e39/ak/e39ibus/app/p028/e;Lcom/e39/ak/e39ibus/app/p028/e$a;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/p028/e$h;-><init>(Lcom/e39/ak/e39ibus/app/p028/e;)V

    return-void
.end method


# virtual methods
.method protected varargs a([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 10

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e$h;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->c:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/e39/ak/e39ibus/app/p028/e;->b(Lcom/e39/ak/e39ibus/app/p028/e;Ljava/lang/String;)Ljava/lang/String;

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e$h;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/p028/e;->a(Lcom/e39/ak/e39ibus/app/p028/e;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e$h;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/p028/e;->d:Landroid/content/Context;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/e$h;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/p028/e;->d:Landroid/content/Context;

    const v2, 0x7f1202ae

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5e359e38230125L    # 3.7075247854780197E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/e39/ak/e39ibus/app/p028/e;->b(Lcom/e39/ak/e39ibus/app/p028/e;Ljava/lang/String;)Ljava/lang/String;

    .line 4
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e$h;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    sget-object v0, Lcom/e39/ak/e39ibus/app/t1/c;->d:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/e39/ak/e39ibus/app/p028/e;->d(Lcom/e39/ak/e39ibus/app/p028/e;Ljava/lang/String;)Ljava/lang/String;

    .line 5
    new-instance p1, Lcom/e39/ak/e39ibus/app/p028/d;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/e$h;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/e;->e(Lcom/e39/ak/e39ibus/app/p028/e;)Ljava/lang/String;

    move-result-object v2

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/e$h;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/e;->f(Lcom/e39/ak/e39ibus/app/p028/e;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/e$h;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/e;->g(Lcom/e39/ak/e39ibus/app/p028/e;)I

    move-result v4

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/e$h;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/e;->h(Lcom/e39/ak/e39ibus/app/p028/e;)Ljava/lang/String;

    move-result-object v5

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/e$h;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/e;->i(Lcom/e39/ak/e39ibus/app/p028/e;)Ljava/lang/String;

    move-result-object v6

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/e$h;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/e;->a(Lcom/e39/ak/e39ibus/app/p028/e;)Ljava/lang/String;

    move-result-object v7

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/e$h;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/e;->c(Lcom/e39/ak/e39ibus/app/p028/e;)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    move-object v1, p1

    invoke-direct/range {v1 .. v9}, Lcom/e39/ak/e39ibus/app/p028/d;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/e$h;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/p028/e;->e:Landroid/app/Activity;

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/p028/d;->c(Landroid/app/Activity;)Lcom/e39/ak/e39ibus/app/p028/b;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e$h;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    const/4 p1, 0x0

    return-object p1
.end method

.method protected b(Ljava/lang/Void;)V
    .locals 3

    .line 1
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e$h;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p028/b;->g()I

    move-result p1

    sget v0, Lcom/e39/ak/e39ibus/app/p028/f;->t:I

    if-ne p1, v0, :cond_0

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e$h;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/e$h;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-static {p1, v0}, Lcom/e39/ak/e39ibus/app/p028/e;->j(Lcom/e39/ak/e39ibus/app/p028/e;Lcom/e39/ak/e39ibus/app/p028/b;)V

    goto :goto_0

    .line 4
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e$h;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p028/b;->g()I

    move-result p1

    sget v0, Lcom/e39/ak/e39ibus/app/p028/f;->u:I

    const/4 v1, 0x0

    if-ne p1, v0, :cond_2

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e$h;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    iget-boolean v0, p1, Lcom/e39/ak/e39ibus/app/p028/e;->b:Z

    if-nez v0, :cond_1

    .line 6
    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/p028/e;->d:Landroid/content/Context;

    const v2, 0x7f120332

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/p028/e;->o(Ljava/lang/String;)V

    .line 7
    :cond_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e$h;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    iput-boolean v1, p1, Lcom/e39/ak/e39ibus/app/p028/e;->b:Z

    goto :goto_0

    .line 8
    :cond_2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e$h;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    iget-boolean v0, p1, Lcom/e39/ak/e39ibus/app/p028/e;->b:Z

    if-nez v0, :cond_3

    .line 9
    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/p028/e;->d:Landroid/content/Context;

    const v2, 0x7f120096

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/p028/e;->o(Ljava/lang/String;)V

    .line 10
    :cond_3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e$h;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    iput-boolean v1, p1, Lcom/e39/ak/e39ibus/app/p028/e;->b:Z

    :goto_0
    return-void
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/p028/e$h;->a([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/p028/e$h;->b(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 0

    .line 1
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    return-void
.end method

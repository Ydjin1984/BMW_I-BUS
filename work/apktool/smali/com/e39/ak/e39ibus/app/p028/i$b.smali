.class final Lcom/e39/ak/e39ibus/app/p028/i$b;
.super Landroid/os/AsyncTask;
.source "c2.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/p028/i;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "b"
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

.field final synthetic b:Lcom/e39/ak/e39ibus/app/p028/i;


# direct methods
.method public constructor <init>(Lcom/e39/ak/e39ibus/app/p028/i;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs a([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 10

    const-wide v0, 0x2d5e649938230125L    # 3.730047394085173E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance p1, Lcom/e39/ak/e39ibus/app/p028/d;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/i;->e(Lcom/e39/ak/e39ibus/app/p028/i;)Ljava/lang/String;

    move-result-object v2

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/i;->d(Lcom/e39/ak/e39ibus/app/p028/i;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/i;->c(Lcom/e39/ak/e39ibus/app/p028/i;)I

    move-result v4

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/i;->f(Lcom/e39/ak/e39ibus/app/p028/i;)Ljava/lang/String;

    move-result-object v5

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/i;->b(Lcom/e39/ak/e39ibus/app/p028/i;)Ljava/lang/String;

    move-result-object v6

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/i;->h(Lcom/e39/ak/e39ibus/app/p028/i;)Ljava/lang/String;

    move-result-object v7

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/i;->i(Lcom/e39/ak/e39ibus/app/p028/i;)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    move-object v1, p1

    invoke-direct/range {v1 .. v9}, Lcom/e39/ak/e39ibus/app/p028/d;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/p028/i;->k()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/p028/d;->c(Landroid/app/Activity;)Lcom/e39/ak/e39ibus/app/p028/b;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    .line 3
    invoke-static {p1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p028/b;->g()I

    move-result p1

    sget v0, Lcom/e39/ak/e39ibus/app/p028/f;->t:I

    if-ne p1, v0, :cond_6

    const-wide v0, 0x2d5e649438230125L    # 3.7300380307324636E-90

    .line 4
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    .line 5
    sget-object v0, Landroid/os/Build;->SERIAL:Ljava/lang/String;

    const-wide v1, 0x2d5e649738230125L    # 3.730043648744089E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Le/t/d/i;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 6
    :try_start_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/p028/i;->n()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    sget-object v3, Lcom/e39/ak/e39ibus/app/p028/f;->o:Ljava/lang/String;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    const-wide v5, 0x2d5e648f38230125L    # 3.730028667379754E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {v6}, Lcom/e39/ak/e39ibus/app/p028/i;->m()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v6, 0x2d5e648438230125L    # 3.7300080680037935E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v0, v5}, Lcom/e39/ak/e39ibus/app/p028/i;->a(Lcom/e39/ak/e39ibus/app/p028/i;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/p028/i;->n()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget-object v1, Lcom/e39/ak/e39ibus/app/p028/f;->p:Ljava/lang/String;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/p028/i;->g(Lcom/e39/ak/e39ibus/app/p028/i;)Lcom/e39/ak/e39ibus/app/j1;

    move-result-object v3

    invoke-virtual {v3}, Lcom/e39/ak/e39ibus/app/j1;->b()[B

    move-result-object v3

    invoke-static {v3, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 8
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 9
    :cond_0
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/p028/i;->n()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget-object v1, Lcom/e39/ak/e39ibus/app/p028/f;->k:Ljava/lang/String;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {v3}, Lcom/e39/ak/e39ibus/app/p028/i;->l()Lcom/e39/ak/e39ibus/app/p028/a;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v5}, Lcom/e39/ak/e39ibus/app/p028/b;->c()Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v5

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-static {v6}, Lcom/e39/ak/e39ibus/app/p028/i;->e(Lcom/e39/ak/e39ibus/app/p028/i;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/e39/ak/e39ibus/app/p028/c;->JjEw21yA([Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5e6b7c38230125L    # 3.733348912250502E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {v5}, Lcom/e39/ak/e39ibus/app/p028/i;->m()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x2d5e6b4938230125L    # 3.733253406052866E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3, v4, v5}, Lcom/e39/ak/e39ibus/app/p028/i;->a(Lcom/e39/ak/e39ibus/app/p028/i;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 10
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/p028/i;->n()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget-object v1, Lcom/e39/ak/e39ibus/app/p028/f;->m:Ljava/lang/String;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/p028/i;->g(Lcom/e39/ak/e39ibus/app/p028/i;)Lcom/e39/ak/e39ibus/app/j1;

    move-result-object v3

    invoke-virtual {v3}, Lcom/e39/ak/e39ibus/app/j1;->b()[B

    move-result-object v3

    invoke-static {v3, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 11
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 12
    :goto_1
    :try_start_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/p028/i;->n()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget-object v1, Lcom/e39/ak/e39ibus/app/p028/f;->i:Ljava/lang/String;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {v3}, Lcom/e39/ak/e39ibus/app/p028/i;->l()Lcom/e39/ak/e39ibus/app/p028/a;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v5}, Lcom/e39/ak/e39ibus/app/p028/b;->c()Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/p028/c;->eru38zdIx3([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5e6b3638230125L    # 3.7332178253125705E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {v5}, Lcom/e39/ak/e39ibus/app/p028/i;->m()Landroid/content/Context;

    move-result-object v5

    const v6, 0x7f120493

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x2d5e6b0338230125L    # 3.7331223191149348E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3, v4, v5}, Lcom/e39/ak/e39ibus/app/p028/i;->a(Lcom/e39/ak/e39ibus/app/p028/i;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 13
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/p028/i;->n()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget-object v1, Lcom/e39/ak/e39ibus/app/p028/f;->l:Ljava/lang/String;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/p028/i;->g(Lcom/e39/ak/e39ibus/app/p028/i;)Lcom/e39/ak/e39ibus/app/j1;

    move-result-object v3

    invoke-virtual {v3}, Lcom/e39/ak/e39ibus/app/j1;->b()[B

    move-result-object v3

    invoke-static {v3, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    .line 14
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 15
    :goto_2
    :try_start_3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/p028/i;->n()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget-object v1, Lcom/e39/ak/e39ibus/app/p028/f;->j:Ljava/lang/String;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {v3}, Lcom/e39/ak/e39ibus/app/p028/i;->l()Lcom/e39/ak/e39ibus/app/p028/a;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-static {v5}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v5}, Lcom/e39/ak/e39ibus/app/p028/b;->c()Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/p028/c;->ZnndT4t80([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5e6bdb38230125L    # 3.73352681595198E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {v6}, Lcom/e39/ak/e39ibus/app/p028/i;->m()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v6, 0x2d5e6ba438230125L    # 3.733423819072177E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/e39/ak/e39ibus/app/p028/i;->a(Lcom/e39/ak/e39ibus/app/p028/i;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 16
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/p028/i;->n()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget-object v1, Lcom/e39/ak/e39ibus/app/p028/f;->n:Ljava/lang/String;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/p028/i;->g(Lcom/e39/ak/e39ibus/app/p028/i;)Lcom/e39/ak/e39ibus/app/j1;

    move-result-object v3

    invoke-virtual {v3}, Lcom/e39/ak/e39ibus/app/j1;->b()[B

    move-result-object v3

    invoke-static {v3, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    :catch_3
    move-exception v0

    .line 17
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 18
    :goto_3
    :try_start_4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/p028/i;->n()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/e39/ak/e39ibus/app/p028/f;->l:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/e39/ak/e39ibus/app/p028/f;->m:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/p028/i;->l()Lcom/e39/ak/e39ibus/app/p028/a;

    move-result-object v2

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-static {v3}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lcom/e39/ak/e39ibus/app/p028/b;->c()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/p028/c;->aQmcxS5k9pL([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_4

    :catch_4
    move-exception v0

    .line 19
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 20
    :goto_4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-static {v0}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/p028/b;->c()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/c;->wIl30UcaA([Ljava/lang/Object;)I

    move-result v0

    const-wide v1, 0x2d5e6ba138230125L    # 3.7334182010605513E-90

    .line 21
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-nez v1, :cond_1

    goto/16 :goto_5

    :cond_1
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v0, v1, :cond_3

    .line 22
    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    const-wide v2, 0x2d5e6ba238230125L    # 3.733420073731093E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Le/t/d/i;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-wide v1, 0x2d5e6b9f38230125L    # 3.7334144557194676E-90

    .line 23
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    .line 24
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e6b9938230125L    # 3.7334032196962163E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 25
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->A0()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/o1;->Q:Ljava/lang/String;

    .line 26
    :try_start_5
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/p028/i;->n()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/e39/ak/e39ibus/app/p028/f;->i:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/e39/ak/e39ibus/app/p028/f;->k:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/e39/ak/e39ibus/app/p028/a;

    const-wide v4, 0x2d5e6b9538230125L    # 3.733395729014049E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/e39/ak/e39ibus/app/p028/a;-><init>(Ljava/lang/String;)V

    new-instance v4, Lcom/e39/ak/e39ibus/app/p028/a;

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->A0()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/e39/ak/e39ibus/app/p028/a;-><init>(Ljava/lang/String;)V

    const-wide v5, 0x2d5e6a6738230125L    # 3.732830182510402E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5e6a3138230125L    # 3.7327290583011406E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Le/y/e;

    const-wide v5, 0x2d5e6a0238230125L    # 3.7326410427856724E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Le/y/e;-><init>(Ljava/lang/String;)V

    const-wide v5, 0x2d5e6afe38230125L    # 3.7331129557622254E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Le/y/e;->c(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 27
    new-instance v1, Lcom/e39/ak/e39ibus/app/p028/a;

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->A0()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/e39/ak/e39ibus/app/p028/a;-><init>(Ljava/lang/String;)V

    const-wide v2, 0x2d5e6af938230125L    # 3.733103592409516E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/o1;->o1:Ljava/lang/String;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    goto :goto_5

    :catch_5
    move-exception v1

    .line 28
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    :goto_5
    const-wide v1, 0x2d5e6acb38230125L    # 3.7330174495645897E-90

    .line 29
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const-wide v2, 0x2d5e6ac538230125L    # 3.7330062135413384E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    const-wide v3, 0x2d5e6ac638230125L    # 3.7330080862118803E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    add-int/2addr v1, v2

    if-ne v0, v1, :cond_5

    .line 30
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    const-wide v1, 0x2d5e6a9538230125L    # 3.7329163253553283E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Le/t/d/i;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    const-wide v0, 0x2d5e6a9638230125L    # 3.73291819802587E-90

    .line 31
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    .line 32
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v1, 0x2d5e6a9038230125L    # 3.732906962002619E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 33
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->A0()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/o1;->Q:Ljava/lang/String;

    .line 34
    :try_start_6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/p028/i;->n()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/e39/ak/e39ibus/app/p028/f;->i:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/e39/ak/e39ibus/app/p028/f;->k:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/p028/a;

    const-wide v3, 0x2d5e6a8c38230125L    # 3.7328994713204514E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/e39/ak/e39ibus/app/p028/a;-><init>(Ljava/lang/String;)V

    new-instance v3, Lcom/e39/ak/e39ibus/app/p028/a;

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->A0()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/e39/ak/e39ibus/app/p028/a;-><init>(Ljava/lang/String;)V

    const-wide v4, 0x2d5e695e38230125L    # 3.7323339248168046E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5e692838230125L    # 3.7322328006075433E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Le/y/e;

    const-wide v4, 0x2d5e69f538230125L    # 3.732616698068628E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Le/y/e;-><init>(Ljava/lang/String;)V

    const-wide v4, 0x2d5e69f138230125L    # 3.7326092073864605E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Le/y/e;->c(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 35
    new-instance v0, Lcom/e39/ak/e39ibus/app/p028/a;

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->A0()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/e39/ak/e39ibus/app/p028/a;-><init>(Ljava/lang/String;)V

    const-wide v1, 0x2d5e69f038230125L    # 3.7326073347159186E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/o1;->o1:Ljava/lang/String;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_6

    goto :goto_6

    :catch_6
    move-exception v0

    .line 36
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 37
    :goto_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v1, 0x2d5e69c238230125L    # 3.7325211918709923E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 38
    :try_start_7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p028/i;->n()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/e39/ak/e39ibus/app/p028/f;->j:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/e39/ak/e39ibus/app/p028/f;->k:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/p028/a;

    const-wide v2, 0x2d5e69ba38230125L    # 3.7325062105066573E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/e39/ak/e39ibus/app/p028/a;-><init>(Ljava/lang/String;)V

    new-instance v2, Lcom/e39/ak/e39ibus/app/p028/a;

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->A0()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/e39/ak/e39ibus/app/p028/a;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v4, 0x2d5e698438230125L    # 3.732405086297396E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lcom/e39/ak/e39ibus/app/o1;->q1:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5e685638230125L    # 3.731839539793749E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Le/y/e;

    const-wide v3, 0x2d5e682338230125L    # 3.7317440335961134E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Le/y/e;-><init>(Ljava/lang/String;)V

    const-wide v3, 0x2d5e681f38230125L    # 3.731736542913946E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Le/y/e;->c(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 39
    new-instance p1, Lcom/e39/ak/e39ibus/app/p028/a;

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->A0()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/e39/ak/e39ibus/app/p028/a;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v1, 0x2d5e681e38230125L    # 3.731734670243404E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->q1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/e39/ak/e39ibus/app/o1;->p1:Ljava/lang/String;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_7

    goto :goto_7

    :catch_7
    move-exception p1

    .line 40
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 41
    :cond_5
    :goto_7
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    if-eqz p1, :cond_6

    .line 42
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-static {p1}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p028/b;->f()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/t1/c;->f(Ljava/lang/String;)Z

    .line 43
    :try_start_8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p028/i;->n()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/e39/ak/e39ibus/app/p028/f;->p:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/e39/ak/e39ibus/app/p028/f;->l:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/p028/i;->l()Lcom/e39/ak/e39ibus/app/p028/a;

    move-result-object v1

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-static {v2}, Le/t/d/i;->c(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/p028/b;->f()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_8

    goto :goto_8

    :catch_8
    move-exception p1

    .line 44
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_6
    :goto_8
    const/4 p1, 0x0

    return-object p1
.end method

.method protected b(Ljava/lang/Void;)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    const-wide v0, 0x2d5e68e838230125L    # 3.732112949692863E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    .line 3
    new-instance p1, Lcom/e39/ak/e39ibus/app/d;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/i$b;->b:Lcom/e39/ak/e39ibus/app/p028/i;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/p028/i;->k()Landroid/app/Activity;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/e39/ak/e39ibus/app/d;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/d;->e()V

    return-void
.end method

.method public bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/p028/i$b;->a([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/p028/i$b;->b(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 0

    .line 1
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    return-void
.end method

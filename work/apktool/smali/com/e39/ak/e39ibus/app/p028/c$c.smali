.class final Lcom/e39/ak/e39ibus/app/p028/c$c;
.super Landroid/os/AsyncTask;
.source "c.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/p028/c;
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
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field private a:Lcom/e39/ak/e39ibus/app/p028/b;

.field final synthetic b:Lcom/e39/ak/e39ibus/app/p028/c;


# direct methods
.method private constructor <init>(Lcom/e39/ak/e39ibus/app/p028/c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/e39/ak/e39ibus/app/p028/c;Lcom/e39/ak/e39ibus/app/p028/c$a;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/p028/c$c;-><init>(Lcom/e39/ak/e39ibus/app/p028/c;)V

    return-void
.end method


# virtual methods
.method protected varargs a([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 9

    .line 1
    new-instance p1, Lcom/e39/ak/e39ibus/app/p028/d;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/c;->b(Lcom/e39/ak/e39ibus/app/p028/c;)Ljava/lang/String;

    move-result-object v1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/c;->c(Lcom/e39/ak/e39ibus/app/p028/c;)Ljava/lang/String;

    move-result-object v2

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/c;->d(Lcom/e39/ak/e39ibus/app/p028/c;)I

    move-result v3

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/c;->e(Lcom/e39/ak/e39ibus/app/p028/c;)Ljava/lang/String;

    move-result-object v4

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/c;->f(Lcom/e39/ak/e39ibus/app/p028/c;)Ljava/lang/String;

    move-result-object v5

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/c;->g(Lcom/e39/ak/e39ibus/app/p028/c;)Ljava/lang/String;

    move-result-object v6

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/c;->h(Lcom/e39/ak/e39ibus/app/p028/c;)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    move-object v0, p1

    invoke-direct/range {v0 .. v8}, Lcom/e39/ak/e39ibus/app/p028/d;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/p028/c;->d:Landroid/app/Activity;

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/p028/d;->c(Landroid/app/Activity;)Lcom/e39/ak/e39ibus/app/p028/b;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    .line 3
    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p028/b;->g()I

    move-result p1

    sget v0, Lcom/e39/ak/e39ibus/app/p028/f;->t:I

    if-ne p1, v0, :cond_1

    const-wide v0, 0x2d5e304338230125L    # 3.7049573541651065E-90

    .line 4
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    .line 5
    sget-object p1, Landroid/os/Build;->SERIAL:Ljava/lang/String;

    const-wide v0, 0x2d5e304238230125L    # 3.7049554814945646E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 6
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/p028/c;->e:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget-object v2, Lcom/e39/ak/e39ibus/app/p028/f;->o:Ljava/lang/String;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/p028/c;->c:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5e303a38230125L    # 3.7049405001302296E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, p1, v4}, Lcom/e39/ak/e39ibus/app/p028/c;->i(Lcom/e39/ak/e39ibus/app/p028/c;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/c;->e:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object v0, Lcom/e39/ak/e39ibus/app/p028/f;->p:Ljava/lang/String;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/p028/c;->j(Lcom/e39/ak/e39ibus/app/p028/c;)Lcom/e39/ak/e39ibus/app/j1;

    move-result-object v2

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/j1;->b()[B

    move-result-object v2

    invoke-static {v2, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 8
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 9
    :cond_0
    :goto_0
    :try_start_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/c;->e:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object v0, Lcom/e39/ak/e39ibus/app/p028/f;->k:Ljava/lang/String;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/p028/c;->h:Lcom/e39/ak/e39ibus/app/p028/a;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-virtual {v4}, Lcom/e39/ak/e39ibus/app/p028/b;->c()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/p028/c;->b(Lcom/e39/ak/e39ibus/app/p028/c;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/e39/ak/e39ibus/app/p028/c;->uH8euzg3rDd6([Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p028/c;->c:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/e39/ak/e39ibus/app/p028/c;->i(Lcom/e39/ak/e39ibus/app/p028/c;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 10
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/c;->e:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object v0, Lcom/e39/ak/e39ibus/app/p028/f;->m:Ljava/lang/String;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/p028/c;->j(Lcom/e39/ak/e39ibus/app/p028/c;)Lcom/e39/ak/e39ibus/app/j1;

    move-result-object v2

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/j1;->b()[B

    move-result-object v2

    invoke-static {v2, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 11
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 12
    :goto_1
    :try_start_2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/c;->e:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object v0, Lcom/e39/ak/e39ibus/app/p028/f;->i:Ljava/lang/String;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/p028/c;->h:Lcom/e39/ak/e39ibus/app/p028/a;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-virtual {v4}, Lcom/e39/ak/e39ibus/app/p028/b;->c()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/e39/ak/e39ibus/app/p028/c;->iEj6vpS2Y([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/p028/c;->c:Landroid/content/Context;

    const v5, 0x7f120493

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/e39/ak/e39ibus/app/p028/c;->i(Lcom/e39/ak/e39ibus/app/p028/c;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 13
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/c;->e:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object v0, Lcom/e39/ak/e39ibus/app/p028/f;->l:Ljava/lang/String;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/p028/c;->j(Lcom/e39/ak/e39ibus/app/p028/c;)Lcom/e39/ak/e39ibus/app/j1;

    move-result-object v2

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/j1;->b()[B

    move-result-object v2

    invoke-static {v2, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception p1

    .line 14
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 15
    :goto_2
    :try_start_3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/c;->e:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object v0, Lcom/e39/ak/e39ibus/app/p028/f;->j:Ljava/lang/String;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/p028/c;->h:Lcom/e39/ak/e39ibus/app/p028/a;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-virtual {v4}, Lcom/e39/ak/e39ibus/app/p028/b;->c()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/e39/ak/e39ibus/app/p028/c;->lLwM3j7Sz([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/p028/c;->c:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5e303238230125L    # 3.7049255187658946E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/e39/ak/e39ibus/app/p028/c;->i(Lcom/e39/ak/e39ibus/app/p028/c;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 16
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/c;->e:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object v0, Lcom/e39/ak/e39ibus/app/p028/f;->n:Ljava/lang/String;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    invoke-static {v2}, Lcom/e39/ak/e39ibus/app/p028/c;->j(Lcom/e39/ak/e39ibus/app/p028/c;)Lcom/e39/ak/e39ibus/app/j1;

    move-result-object v2

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/j1;->b()[B

    move-result-object v2

    invoke-static {v2, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    :catch_3
    move-exception p1

    .line 17
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 18
    :goto_3
    :try_start_4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/c;->e:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/e39/ak/e39ibus/app/p028/f;->l:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/e39/ak/e39ibus/app/p028/f;->m:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/p028/c;->h:Lcom/e39/ak/e39ibus/app/p028/a;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-virtual {v3}, Lcom/e39/ak/e39ibus/app/p028/b;->c()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/e39/ak/e39ibus/app/p028/c;->drzi3zFjdu7r([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_4

    :catch_4
    move-exception p1

    .line 19
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 20
    :goto_4
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    if-eqz p1, :cond_1

    .line 21
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p028/b;->f()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/t1/c;->f(Ljava/lang/String;)Z

    .line 22
    :try_start_5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/c;->e:Landroid/content/SharedPreferences;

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

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/p028/c;->h:Lcom/e39/ak/e39ibus/app/p028/a;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/p028/b;->f()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    goto :goto_5

    :catch_5
    move-exception p1

    .line 23
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_5
    const/4 p1, 0x0

    return-object p1
.end method

.method protected b(Ljava/lang/Void;)V
    .locals 8

    .line 1
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    const-wide v0, 0x2d5e302f38230125L    # 3.704919900754269E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/p028/b;->g()I

    move-result v0

    sget v1, Lcom/e39/ak/e39ibus/app/p028/f;->t:I

    if-ne v0, v1, :cond_9

    const-wide v0, 0x2d5e302e38230125L    # 3.704918028083727E-90

    .line 4
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    .line 5
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/p028/b;->c()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/p028/c;->wIl30UcaA([Ljava/lang/Object;)I

    move-result v1

    const-wide v2, 0x2d5e302938230125L    # 3.7049086647310177E-90

    .line 6
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v1, v2, :cond_1

    .line 7
    sget-object v2, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    const-wide v3, 0x2d5e302a38230125L    # 3.7049105374015596E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-wide v2, 0x2d5e302738230125L    # 3.704904919389934E-90

    .line 8
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    .line 9
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5e302138230125L    # 3.7048936833666827E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 10
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->A0()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/e39/ak/e39ibus/app/o1;->Q:Ljava/lang/String;

    .line 11
    :try_start_0
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/p028/c;->e:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/e39/ak/e39ibus/app/p028/f;->i:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lcom/e39/ak/e39ibus/app/p028/f;->k:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/e39/ak/e39ibus/app/p028/a;

    const-wide v5, 0x2d5e301d38230125L    # 3.704886192684515E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/e39/ak/e39ibus/app/p028/a;-><init>(Ljava/lang/String;)V

    new-instance v5, Lcom/e39/ak/e39ibus/app/p028/a;

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->A0()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/e39/ak/e39ibus/app/p028/a;-><init>(Ljava/lang/String;)V

    const-wide v6, 0x2d5e30ef38230125L    # 3.7052794534983093E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5e30b938230125L    # 3.705178329289048E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x2d5e30b538230125L    # 3.7051708386068805E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 12
    new-instance v2, Lcom/e39/ak/e39ibus/app/p028/a;

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->A0()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/e39/ak/e39ibus/app/p028/a;-><init>(Ljava/lang/String;)V

    const-wide v3, 0x2d5e30b438230125L    # 3.7051689659363386E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/e39/ak/e39ibus/app/o1;->o1:Ljava/lang/String;

    .line 13
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/p028/c;->e:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/e39/ak/e39ibus/app/p028/f;->j:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lcom/e39/ak/e39ibus/app/p028/f;->k:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/e39/ak/e39ibus/app/p028/a;

    const-wide v5, 0x2d5e308638230125L    # 3.7050828230914123E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/e39/ak/e39ibus/app/p028/a;-><init>(Ljava/lang/String;)V

    new-instance v5, Lcom/e39/ak/e39ibus/app/p028/a;

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->A0()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/e39/ak/e39ibus/app/p028/a;-><init>(Ljava/lang/String;)V

    const-wide v6, 0x2d5e375038230125L    # 3.7083375244931943E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5e371c38230125L    # 3.7082401456250167E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x2d5e371838230125L    # 3.708232654942849E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 14
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    const-wide v2, 0x2d5e371b38230125L    # 3.708238272954475E-90

    .line 15
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const-wide v3, 0x2d5e371538230125L    # 3.7082270369312235E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    add-int/2addr v2, v3

    if-ne v1, v2, :cond_3

    .line 16
    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    const-wide v2, 0x2d5e371638230125L    # 3.7082289096017654E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-wide v0, 0x2d5e371338230125L    # 3.70822329159014E-90

    .line 17
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    .line 18
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e370d38230125L    # 3.7082120555668885E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 19
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->A0()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/o1;->Q:Ljava/lang/String;

    .line 20
    :try_start_1
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/p028/c;->e:Landroid/content/SharedPreferences;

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

    const-wide v4, 0x2d5e370938230125L    # 3.708204564884721E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/e39/ak/e39ibus/app/p028/a;-><init>(Ljava/lang/String;)V

    new-instance v4, Lcom/e39/ak/e39ibus/app/p028/a;

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->A0()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/e39/ak/e39ibus/app/p028/a;-><init>(Ljava/lang/String;)V

    const-wide v5, 0x2d5e37db38230125L    # 3.708597825698515E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5e37a538230125L    # 3.708496701489254E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5e37a138230125L    # 3.7084892108070863E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 21
    new-instance v1, Lcom/e39/ak/e39ibus/app/p028/a;

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->A0()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/e39/ak/e39ibus/app/p028/a;-><init>(Ljava/lang/String;)V

    const-wide v2, 0x2d5e37a038230125L    # 3.7084873381365444E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/o1;->o1:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v1

    .line 22
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 23
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e367238230125L    # 3.7079217916328976E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 24
    :try_start_2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/p028/c;->e:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/e39/ak/e39ibus/app/p028/f;->j:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/e39/ak/e39ibus/app/p028/f;->k:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/e39/ak/e39ibus/app/p028/a;

    const-wide v4, 0x2d5e366a38230125L    # 3.7079068102685626E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/e39/ak/e39ibus/app/p028/a;-><init>(Ljava/lang/String;)V

    new-instance v4, Lcom/e39/ak/e39ibus/app/p028/a;

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->A0()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/e39/ak/e39ibus/app/p028/a;-><init>(Ljava/lang/String;)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v6, 0x2d5e363438230125L    # 3.7078056860593012E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v6, Lcom/e39/ak/e39ibus/app/o1;->q1:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5e360638230125L    # 3.707719543214375E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5e360238230125L    # 3.7077120525322074E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 25
    new-instance v1, Lcom/e39/ak/e39ibus/app/p028/a;

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->A0()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/e39/ak/e39ibus/app/p028/a;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v3, 0x2d5e36fd38230125L    # 3.7081820928382185E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/e39/ak/e39ibus/app/o1;->q1:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/e39/ak/e39ibus/app/p028/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/e39/ak/e39ibus/app/o1;->p1:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v1

    .line 26
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 27
    :cond_3
    :goto_2
    new-instance v1, Lcom/e39/ak/e39ibus/app/d;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/p028/c;->d:Landroid/app/Activity;

    invoke-direct {v1, v2}, Lcom/e39/ak/e39ibus/app/d;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/d;->e()V

    const-wide v1, 0x2d5e36cf38230125L    # 3.708095949993292E-90

    .line 28
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/p028/b;->f()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/t1/c;->f(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_3

    .line 29
    :cond_4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/p028/c;->c:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120005

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/p028/c;->g:Ljava/lang/String;

    .line 30
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/p028/c;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/p028/c;->q(Ljava/lang/String;)V

    goto/16 :goto_4

    .line 31
    :cond_5
    :goto_3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/p028/b;->f()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/e39/ak/e39ibus/app/t1/c;->f(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 32
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    .line 33
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e36ce38230125L    # 3.7080940773227503E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 34
    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e36ca38230125L    # 3.7080865866405828E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 35
    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    const-wide v2, 0x2d5e36c038230125L    # 3.708067859935164E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    .line 36
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e36bd38230125L    # 3.7080622419235384E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 37
    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e36bf38230125L    # 3.708065987264622E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 38
    :cond_8
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/p028/c;->c:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f120006

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/e39/ak/e39ibus/app/p028/c;->g:Ljava/lang/String;

    .line 39
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/p028/c;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/p028/c;->q(Ljava/lang/String;)V

    goto :goto_4

    .line 40
    :cond_9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/p028/b;->g()I

    move-result v0

    sget v1, Lcom/e39/ak/e39ibus/app/p028/f;->u:I

    if-ne v0, v1, :cond_a

    .line 41
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/p028/c;->c:Landroid/content/Context;

    const v2, 0x7f120332

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/p028/c;->g:Ljava/lang/String;

    .line 42
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/p028/c;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/p028/c;->q(Ljava/lang/String;)V

    goto :goto_4

    .line 43
    :cond_a
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v2, 0x2d5e36b938230125L    # 3.708054751241371E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-virtual {v2}, Lcom/e39/ak/e39ibus/app/p028/b;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e36b338230125L    # 3.7080435152181196E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/p028/c;->c:Landroid/content/Context;

    const v3, 0x7f120096

    .line 44
    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/e39/ak/e39ibus/app/p028/c;->g:Ljava/lang/String;

    .line 45
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/p028/c;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/p028/c;->q(Ljava/lang/String;)V

    .line 46
    :goto_4
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->a0()Z

    move-result v0

    if-eqz v0, :cond_b

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->r1:Z

    if-nez v0, :cond_b

    .line 47
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->w()V

    .line 48
    :cond_b
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->b:Lcom/e39/ak/e39ibus/app/p028/c;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/p028/c;->a()V

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/c$c;->a:Lcom/e39/ak/e39ibus/app/p028/b;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p028/b;->h()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    return-void
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/p028/c$c;->a([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/p028/c$c;->b(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 0

    .line 1
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    return-void
.end method

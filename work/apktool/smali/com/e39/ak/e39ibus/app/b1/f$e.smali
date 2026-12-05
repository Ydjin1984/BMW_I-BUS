.class public Lcom/e39/ak/e39ibus/app/b1/f$e;
.super Landroid/os/AsyncTask;
.source "DSPCoding.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/b1/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "e"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private a:Landroid/app/ProgressDialog;

.field private b:Landroid/content/Context;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/b1/f;


# direct methods
.method public constructor <init>(Lcom/e39/ak/e39ibus/app/b1/f;Landroid/content/Context;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/f$e;->c:Lcom/e39/ak/e39ibus/app/b1/f;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 2
    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/b1/f$e;->b:Landroid/content/Context;

    .line 3
    new-instance p1, Landroid/app/ProgressDialog;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/b1/f$e;->b:Landroid/content/Context;

    invoke-direct {p1, p2}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/f$e;->a:Landroid/app/ProgressDialog;

    return-void
.end method


# virtual methods
.method protected varargs a([Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/4 p1, 0x0

    new-array v0, p1, [I

    .line 1
    sget v1, Lcom/e39/ak/e39ibus/app/b1/f;->j:I

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_0

    new-array v0, v2, [I

    const/16 v1, 0x45

    aput v1, v0, p1

    goto :goto_0

    :cond_0
    if-ne v1, v2, :cond_1

    new-array v0, v2, [I

    const/16 v1, 0x53

    aput v1, v0, p1

    .line 2
    :cond_1
    :goto_0
    invoke-virtual {p0, v0}, Lcom/e39/ak/e39ibus/app/b1/f$e;->d([I)V

    const-wide v0, 0x2d5e89db38230125L    # 3.7479089257135946E-90

    .line 3
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected b(Ljava/lang/String;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/f$e;->a:Landroid/app/ProgressDialog;

    invoke-virtual {p1}, Landroid/app/ProgressDialog;->getProgress()I

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/f$e;->a:Landroid/app/ProgressDialog;

    invoke-virtual {p1}, Landroid/app/ProgressDialog;->dismiss()V

    return-void
.end method

.method protected varargs c([Ljava/lang/String;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f$e;->a:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    aget-object p1, p1, v1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/app/ProgressDialog;->setProgress(I)V

    return-void
.end method

.method public d([I)V
    .locals 13

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f$e;->a:Landroid/app/ProgressDialog;

    array-length v1, p1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMax(I)V

    .line 2
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v0, :cond_4

    aget v4, p1, v2

    const/4 v5, 0x1

    add-int/2addr v3, v5

    new-array v6, v5, [Ljava/lang/String;

    .line 3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v8, 0x2d5e89da38230125L    # 3.7479070530430527E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v1

    invoke-virtual {p0, v6}, Landroid/os/AsyncTask;->publishProgress([Ljava/lang/Object;)V

    .line 4
    array-length v6, p1

    if-ne v3, v6, :cond_0

    .line 5
    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/f$e;->c:Lcom/e39/ak/e39ibus/app/b1/f;

    iput-boolean v5, v6, Lcom/e39/ak/e39ibus/app/b1/f;->z:Z

    .line 6
    :cond_0
    sput v4, Lcom/e39/ak/e39ibus/app/b1/f;->i:I

    .line 7
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v8, 0x2d5e89d538230125L    # 3.7478976896903434E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v8, Lcom/e39/ak/e39ibus/app/b1/f;->i:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v6, 0x6

    new-array v6, v6, [I

    const/16 v7, 0x3f

    aput v7, v6, v1

    const/4 v7, 0x4

    aput v7, v6, v5

    const/4 v8, 0x2

    const/16 v9, 0x6a

    aput v9, v6, v8

    const/4 v8, 0x3

    const/16 v9, 0x8

    aput v9, v6, v8

    aput v4, v6, v7

    const/4 v4, 0x5

    aput v1, v6, v4

    .line 8
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->I1:Z

    .line 9
    invoke-static {v6}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v4

    const-wide/16 v6, 0x0

    .line 10
    iget-object v8, p0, Lcom/e39/ak/e39ibus/app/b1/f$e;->c:Lcom/e39/ak/e39ibus/app/b1/f;

    iput v1, v8, Lcom/e39/ak/e39ibus/app/b1/f;->o:I

    .line 11
    :cond_1
    sget-boolean v8, Lcom/e39/ak/e39ibus/app/o1;->I1:Z

    if-eqz v8, :cond_3

    const-wide/16 v8, 0x3e8

    add-long/2addr v8, v6

    .line 12
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    cmp-long v12, v8, v10

    if-gtz v12, :cond_2

    .line 13
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-wide v6, 0x2d5e89c438230125L    # 3.7478658542911315E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v9, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-wide v6, 0x2d5e89c338230125L    # 3.7478639816205896E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/b1/f$e;->c:Lcom/e39/ak/e39ibus/app/b1/f;

    iget v6, v6, Lcom/e39/ak/e39ibus/app/b1/f;->o:I

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 14
    invoke-static {v4, v5}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 15
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 16
    iget-object v8, p0, Lcom/e39/ak/e39ibus/app/b1/f$e;->c:Lcom/e39/ak/e39ibus/app/b1/f;

    iget v9, v8, Lcom/e39/ak/e39ibus/app/b1/f;->o:I

    add-int/2addr v9, v5

    iput v9, v8, Lcom/e39/ak/e39ibus/app/b1/f;->o:I

    const-wide/16 v8, 0x64

    .line 17
    :try_start_0
    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v8

    .line 18
    invoke-virtual {v8}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 19
    :cond_2
    :goto_1
    iget-object v8, p0, Lcom/e39/ak/e39ibus/app/b1/f$e;->c:Lcom/e39/ak/e39ibus/app/b1/f;

    iget v9, v8, Lcom/e39/ak/e39ibus/app/b1/f;->o:I

    const/16 v10, 0xa

    if-ne v9, v10, :cond_1

    .line 20
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/b1/f$e;->b:Landroid/content/Context;

    const v5, 0x7f120395

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Lcom/e39/ak/e39ibus/app/b1/f;->a(Ljava/lang/String;)V

    .line 21
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/b1/f$e;->c:Lcom/e39/ak/e39ibus/app/b1/f;

    iput v1, v4, Lcom/e39/ak/e39ibus/app/b1/f;->o:I

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_4
    return-void
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/b1/f$e;->a([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/b1/f$e;->b(Ljava/lang/String;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 4

    .line 1
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f$e;->a:Landroid/app/ProgressDialog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/e39/ak/e39ibus/app/MainActivity;->v:Landroid/content/res/Resources;

    const v3, 0x7f12038c

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e89df38230125L    # 3.747916416395762E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f$e;->a:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f$e;->a:Landroid/app/ProgressDialog;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMax(I)V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f$e;->a:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f$e;->a:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f$e;->a:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/f$e;->b:Landroid/content/Context;

    const/high16 v2, 0x1040000

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/b1/f$e$a;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/b1/f$e$a;-><init>(Lcom/e39/ak/e39ibus/app/b1/f$e;)V

    const/4 v3, -0x2

    invoke-virtual {v0, v3, v1, v2}, Landroid/app/ProgressDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f$e;->a:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    return-void
.end method

.method protected bridge synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/b1/f$e;->c([Ljava/lang/String;)V

    return-void
.end method

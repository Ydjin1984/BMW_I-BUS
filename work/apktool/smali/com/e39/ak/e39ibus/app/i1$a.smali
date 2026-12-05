.class public Lcom/e39/ak/e39ibus/app/i1$a;
.super Landroid/os/AsyncTask;
.source "ECUIdentityCheck.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/i1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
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

.field c:Lcom/e39/ak/e39ibus/app/e1;

.field final synthetic d:Lcom/e39/ak/e39ibus/app/i1;


# direct methods
.method public constructor <init>(Lcom/e39/ak/e39ibus/app/i1;Landroid/content/Context;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/i1$a;->d:Lcom/e39/ak/e39ibus/app/i1;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 2
    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/i1$a;->b:Landroid/content/Context;

    .line 3
    new-instance p1, Landroid/app/ProgressDialog;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/i1$a;->b:Landroid/content/Context;

    invoke-direct {p1, p2}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/i1$a;->a:Landroid/app/ProgressDialog;

    .line 4
    new-instance p1, Lcom/e39/ak/e39ibus/app/e1;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/i1$a;->b:Landroid/content/Context;

    invoke-direct {p1, p2}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/i1$a;->c:Lcom/e39/ak/e39ibus/app/e1;

    return-void
.end method


# virtual methods
.method protected varargs a([Ljava/lang/String;)Ljava/lang/String;
    .locals 13

    .line 1
    new-instance p1, Landroid/content/Intent;

    const-string v0, "de.holeschak.bmw_deep_obd.Action.Command"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "custom_action"

    const-string v1, "ibus_app_job"

    .line 2
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "ibus_job_sgbd"

    const-string v1, "unknown"

    .line 3
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "ibus_job_name"

    .line 4
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "ibus_job_args"

    .line 5
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/i1$a;->a:Landroid/app/ProgressDialog;

    sget-object v1, Lcom/e39/ak/e39ibus/app/r1/b/g;->a:[Lcom/e39/ak/e39ibus/app/r1/b/g;

    array-length v2, v1

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setMax(I)V

    .line 7
    array-length v0, v1

    const/4 v2, 0x0

    const-string v3, ""

    const/4 v4, 0x1

    move-object v6, v3

    const/4 v5, 0x0

    const/4 v7, 0x1

    :goto_0
    const-string v8, ";"

    const-string v9, "IBUS_IDENTITY"

    if-ge v5, v0, :cond_2

    aget-object v10, v1, v5

    .line 8
    invoke-virtual {p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result v11

    if-nez v11, :cond_1

    const/4 v11, 0x2

    new-array v11, v11, [Ljava/lang/String;

    .line 9
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    aput-object v12, v11, v2

    iget-object v12, v10, Lcom/e39/ak/e39ibus/app/r1/b/g;->b:Ljava/lang/String;

    aput-object v12, v11, v4

    invoke-virtual {p0, v11}, Landroid/os/AsyncTask;->publishProgress([Ljava/lang/Object;)V

    .line 10
    iget-object v11, p0, Lcom/e39/ak/e39ibus/app/i1$a;->d:Lcom/e39/ak/e39ibus/app/i1;

    iget-object v12, v10, Lcom/e39/ak/e39ibus/app/r1/b/g;->b:Ljava/lang/String;

    invoke-static {v11, v12}, Lcom/e39/ak/e39ibus/app/i1;->a(Lcom/e39/ak/e39ibus/app/i1;Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_0

    .line 11
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v10, Lcom/e39/ak/e39ibus/app/r1/b/g;->b:Ljava/lang/String;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 12
    new-instance v8, Landroid/content/Intent;

    invoke-direct {v8, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 13
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, p0, Lcom/e39/ak/e39ibus/app/i1$a;->b:Landroid/content/Context;

    const v12, 0x7f1200f7

    invoke-virtual {v11, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ": "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v10, Lcom/e39/ak/e39ibus/app/r1/b/g;->b:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "IDENT_MESSAGE"

    invoke-virtual {v8, v10, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 14
    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/i1$a;->b:Landroid/content/Context;

    invoke-static {v9}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v9

    invoke-virtual {v9, v8}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    :cond_0
    add-int/lit8 v7, v7, 0x1

    .line 15
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 16
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/i1$a;->b:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-object v3

    .line 17
    :cond_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/i1$a;->b:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 18
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_3

    .line 19
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result p1

    sub-int/2addr p1, v4

    invoke-virtual {v6, v2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 20
    :cond_3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/i1$a;->b:Landroid/content/Context;

    invoke-static {p1}, Landroidx/preference/j;->b(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 21
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "AvailableECUs"

    invoke-interface {p1, v0, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 22
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 23
    invoke-virtual {v6, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const-string v1, "IDENT_ECU_LIST"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 24
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/i1$a;->b:Landroid/content/Context;

    invoke-static {v0}, Lb/o/a/a;->b(Landroid/content/Context;)Lb/o/a/a;

    move-result-object v0

    invoke-virtual {v0, p1}, Lb/o/a/a;->d(Landroid/content/Intent;)Z

    return-object v3
.end method

.method protected b(Ljava/lang/String;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/i1$a;->a:Landroid/app/ProgressDialog;

    invoke-virtual {p1}, Landroid/app/ProgressDialog;->getProgress()I

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/i1$a;->a:Landroid/app/ProgressDialog;

    invoke-virtual {p1}, Landroid/app/ProgressDialog;->dismiss()V

    return-void
.end method

.method protected varargs c([Ljava/lang/String;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/i1$a;->a:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgress(I)V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/i1$a;->a:Landroid/app/ProgressDialog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/i1$a;->b:Landroid/content/Context;

    const v3, 0x7f12038d

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    aget-object p1, p1, v2

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "..."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/i1$a;->a([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/i1$a;->b(Ljava/lang/String;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 4

    .line 1
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/i1$a;->a:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/i1$a;->b:Landroid/content/Context;

    const v2, 0x7f12000a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/i1$a;->a:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/i1$a;->a:Landroid/app/ProgressDialog;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMax(I)V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/i1$a;->a:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/i1$a;->a:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/i1$a;->a:Landroid/app/ProgressDialog;

    new-instance v1, Lcom/e39/ak/e39ibus/app/i1$a$a;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/i1$a$a;-><init>(Lcom/e39/ak/e39ibus/app/i1$a;)V

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/i1$a;->a:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/i1$a;->b:Landroid/content/Context;

    const/high16 v2, 0x1040000

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/i1$a$b;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/i1$a$b;-><init>(Lcom/e39/ak/e39ibus/app/i1$a;)V

    const/4 v3, -0x2

    invoke-virtual {v0, v3, v1, v2}, Landroid/app/ProgressDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/i1$a;->a:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    return-void
.end method

.method protected bridge synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/i1$a;->c([Ljava/lang/String;)V

    return-void
.end method

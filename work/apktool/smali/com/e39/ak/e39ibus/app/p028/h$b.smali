.class Lcom/e39/ak/e39ibus/app/p028/h$b;
.super Ljava/lang/Object;
.source "UpdateCheck.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/p028/h;->g(Lcom/e39/ak/e39ibus/app/p028/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/p028/h;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/p028/h;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/h;->a:Ljava/lang/String;

    const-wide v0, 0x2d5e38f138230125L    # 3.709118428109157E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5e38f338230125L    # 3.7091221734502407E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v0, p1

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    aget-object p1, p1, v0

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 4
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 6
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    const v2, 0x7f12058d

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 7
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    const v2, 0x7f12011a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 8
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    const v2, 0x7f12058e

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/p028/h$b$a;

    invoke-direct {v2, p0, p2, p1}, Lcom/e39/ak/e39ibus/app/p028/h$b$a;-><init>(Lcom/e39/ak/e39ibus/app/p028/h$b;Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    const p2, 0x7f12058f

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lcom/e39/ak/e39ibus/app/p028/h$b$b;

    invoke-direct {p2, p0}, Lcom/e39/ak/e39ibus/app/p028/h$b$b;-><init>(Lcom/e39/ak/e39ibus/app/p028/h$b;)V

    invoke-virtual {v0, p1, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 10
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_0

    .line 11
    :cond_0
    new-instance p1, Lcom/e39/ak/e39ibus/app/p2/a;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/h;->e:Landroid/app/Activity;

    invoke-direct {p1, p2}, Lcom/e39/ak/e39ibus/app/p2/a;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p2/a;->c()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 12
    new-instance p1, Lcom/e39/ak/e39ibus/app/t0;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-direct {p1, p2}, Lcom/e39/ak/e39ibus/app/t0;-><init>(Landroid/content/Context;)V

    new-array p2, v1, [Ljava/lang/String;

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/p028/h;->a:Ljava/lang/String;

    aput-object v1, p2, v0

    invoke-virtual {p1, p2}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_1
    :goto_0
    return-void
.end method

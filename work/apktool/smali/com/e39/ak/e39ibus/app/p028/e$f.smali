.class Lcom/e39/ak/e39ibus/app/p028/e$f;
.super Ljava/lang/Object;
.source "FirmwareUpdateCheck.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/p028/e;->k(Lcom/e39/ak/e39ibus/app/p028/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/p028/e;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/p028/e;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e$f;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e$f;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/e;->a:Ljava/lang/String;

    const-wide v0, 0x2d5e35a238230125L    # 3.7075322761601872E-90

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

    const-wide v0, 0x2d5e359c38230125L    # 3.707521040136936E-90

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

    move-result p2

    if-eqz p2, :cond_0

    .line 5
    new-instance p2, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/e$f;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/p028/e;->d:Landroid/content/Context;

    invoke-direct {p2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/e$f;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/p028/e;->d:Landroid/content/Context;

    const v1, 0x7f12058d

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/e$f;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/p028/e;->d:Landroid/content/Context;

    const v1, 0x7f12011a

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/e$f;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/p028/e;->d:Landroid/content/Context;

    const v1, 0x7f12058e

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/p028/e$f$a;

    invoke-direct {v1, p0, p1}, Lcom/e39/ak/e39ibus/app/p028/e$f$a;-><init>(Lcom/e39/ak/e39ibus/app/p028/e$f;Ljava/lang/String;)V

    invoke-virtual {p2, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e$f;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/e;->d:Landroid/content/Context;

    const v0, 0x7f12058f

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/e39/ak/e39ibus/app/p028/e$f$b;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/p028/e$f$b;-><init>(Lcom/e39/ak/e39ibus/app/p028/e$f;)V

    invoke-virtual {p2, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 10
    invoke-virtual {p2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_0

    .line 11
    :cond_0
    new-instance p1, Lcom/e39/ak/e39ibus/app/p2/a;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/e$f;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/e;->e:Landroid/app/Activity;

    invoke-direct {p1, p2}, Lcom/e39/ak/e39ibus/app/p2/a;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p2/a;->c()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 12
    new-instance p1, Lcom/e39/ak/e39ibus/app/t0;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/e$f;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/e;->d:Landroid/content/Context;

    invoke-direct {p1, p2}, Lcom/e39/ak/e39ibus/app/t0;-><init>(Landroid/content/Context;)V

    new-array p2, v1, [Ljava/lang/String;

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/e$f;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/p028/e;->a:Ljava/lang/String;

    aput-object v1, p2, v0

    invoke-virtual {p1, p2}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_1
    :goto_0
    return-void
.end method

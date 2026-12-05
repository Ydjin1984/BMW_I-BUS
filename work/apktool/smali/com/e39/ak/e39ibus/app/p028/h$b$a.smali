.class Lcom/e39/ak/e39ibus/app/p028/h$b$a;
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
.field final synthetic b:Ljava/io/File;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/e39/ak/e39ibus/app/p028/h$b;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/p028/h$b;Ljava/io/File;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h$b$a;->d:Lcom/e39/ak/e39ibus/app/p028/h$b;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/h$b$a;->b:Ljava/io/File;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/p028/h$b$a;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 1
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x18

    if-lt p1, p2, :cond_2

    .line 2
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/h$b$a;->d:Lcom/e39/ak/e39ibus/app/p028/h$b;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/h;->e:Landroid/app/Activity;

    const-wide v0, 0x2d5e39df38230125L    # 3.7095641236981236E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/h$b$a;->b:Ljava/io/File;

    invoke-static {p2, v0, v1}, Landroidx/core/content/FileProvider;->f(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p2

    .line 3
    new-instance v0, Landroid/content/Intent;

    const-wide v1, 0x2d5e39bf38230125L    # 3.7095041982407836E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 4
    invoke-virtual {v0, p2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/4 p2, 0x1

    .line 5
    invoke-virtual {v0, p2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const/16 p2, 0x1a

    if-lt p1, p2, :cond_1

    .line 6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h$b$a;->d:Lcom/e39/ak/e39ibus/app/p028/h$b;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h$b$a;->d:Lcom/e39/ak/e39ibus/app/p028/h$b;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_1

    .line 8
    :cond_0
    new-instance p1, Landroid/content/Intent;

    const-wide v1, 0x2d5e399538230125L    # 3.7094255460780247E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 9
    :try_start_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v1, 0x2d5e386938230125L    # 3.7088637449154617E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/h$b$a;->d:Lcom/e39/ak/e39ibus/app/p028/h$b;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 10
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/h$b$a;->d:Lcom/e39/ak/e39ibus/app/p028/h$b;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-virtual {p2, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 11
    :catch_0
    new-instance p1, Landroid/content/Intent;

    const-wide v1, 0x2d5e386038230125L    # 3.708846890880585E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 12
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/h$b$a;->d:Lcom/e39/ak/e39ibus/app/p028/h$b;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-virtual {p2, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 13
    :goto_0
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/h$b$a;->d:Lcom/e39/ak/e39ibus/app/p028/h$b;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-direct {p1, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 14
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/h$b$a;->d:Lcom/e39/ak/e39ibus/app/p028/h$b;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    const v1, 0x7f12058d

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 15
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/h$b$a;->d:Lcom/e39/ak/e39ibus/app/p028/h$b;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    const v1, 0x7f120168

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 16
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/h$b$a;->d:Lcom/e39/ak/e39ibus/app/p028/h$b;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    const v1, 0x7f120521

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    new-instance v1, Lcom/e39/ak/e39ibus/app/p028/h$b$a$a;

    invoke-direct {v1, p0, v0}, Lcom/e39/ak/e39ibus/app/p028/h$b$a$a;-><init>(Lcom/e39/ak/e39ibus/app/p028/h$b$a;Landroid/content/Intent;)V

    invoke-virtual {p1, p2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 17
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_1

    .line 18
    :cond_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h$b$a;->d:Lcom/e39/ak/e39ibus/app/p028/h$b;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 19
    :cond_2
    new-instance p1, Landroid/content/Intent;

    const-wide v0, 0x2d5e383438230125L    # 3.708764493376742E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 20
    new-instance p2, Ljava/io/File;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/h$b$a;->c:Ljava/lang/String;

    invoke-direct {p2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p2

    const-wide v0, 0x2d5e381938230125L    # 3.7087139312721115E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 21
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/h$b$a;->d:Lcom/e39/ak/e39ibus/app/p028/h$b;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/h$b;->b:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-virtual {p2, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :goto_1
    return-void
.end method

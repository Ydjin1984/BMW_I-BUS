.class public Lcom/e39/ak/e39ibus/app/p028/h;
.super Ljava/lang/Object;
.source "UpdateCheck.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/p028/h$g;
    }
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:Z

.field public c:Z

.field d:Landroid/content/Context;

.field e:Landroid/app/Activity;

.field f:Landroid/content/SharedPreferences;

.field g:Lcom/e39/ak/e39ibus/app/e1;

.field h:Z

.field private i:Ljava/lang/String;

.field private j:Ljava/lang/String;

.field private k:Ljava/lang/String;

.field private l:I

.field private m:Ljava/lang/String;

.field private n:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0x2d5e389e38230125L    # 3.708962996454181E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/app/Activity;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide v0, 0x2d5e38ee38230125L    # 3.7091128100975313E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/h;->a:Ljava/lang/String;

    const/4 v0, 0x0

    .line 3
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/p028/h;->b:Z

    .line 4
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/p028/h;->c:Z

    .line 5
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/p028/h;->h:Z

    .line 6
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    .line 7
    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/h;->e:Landroid/app/Activity;

    .line 8
    sget-object p2, Lcom/e39/ak/e39ibus/app/p028/f;->h:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/h;->f:Landroid/content/SharedPreferences;

    .line 9
    new-instance p2, Lcom/e39/ak/e39ibus/app/e1;

    invoke-direct {p2, p1}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/h;->g:Lcom/e39/ak/e39ibus/app/e1;

    const/4 p2, 0x2

    .line 10
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/p028/c;->ez8ak29V(I)[I

    move-result-object p2

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/c;->ez8ak29V(I)[I

    move-result-object v1

    invoke-static {}, Lcom/e39/ak/e39ibus/app/p028/c;->do84BxL1nR()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/e39/ak/e39ibus/app/p028/c;->m([ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Lcom/e39/ak/e39ibus/app/p028/c;->m([ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/e39/ak/e39ibus/app/p028/f;->c:Ljava/lang/String;

    const/4 p2, 0x1

    .line 11
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/p028/c;->ez8ak29V(I)[I

    move-result-object p2

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/c;->ez8ak29V(I)[I

    move-result-object v1

    invoke-static {}, Lcom/e39/ak/e39ibus/app/p028/c;->do84BxL1nR()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/e39/ak/e39ibus/app/p028/c;->m([ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Lcom/e39/ak/e39ibus/app/p028/c;->m([ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/e39/ak/e39ibus/app/p028/f;->d:Ljava/lang/String;

    const/4 p2, 0x4

    .line 12
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/p028/c;->ez8ak29V(I)[I

    move-result-object p2

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/c;->ez8ak29V(I)[I

    move-result-object v1

    invoke-static {}, Lcom/e39/ak/e39ibus/app/p028/c;->do84BxL1nR()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/e39/ak/e39ibus/app/p028/c;->m([ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Lcom/e39/ak/e39ibus/app/p028/c;->m([ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/e39/ak/e39ibus/app/p028/f;->e:Ljava/lang/String;

    const/4 p2, 0x3

    .line 13
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/p028/c;->ez8ak29V(I)[I

    move-result-object p2

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/c;->ez8ak29V(I)[I

    move-result-object v1

    invoke-static {}, Lcom/e39/ak/e39ibus/app/p028/c;->do84BxL1nR()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/e39/ak/e39ibus/app/p028/c;->m([ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Lcom/e39/ak/e39ibus/app/p028/c;->m([ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/e39/ak/e39ibus/app/p028/f;->f:Ljava/lang/String;

    const/4 p2, 0x5

    .line 14
    invoke-static {p2}, Lcom/e39/ak/e39ibus/app/p028/c;->ez8ak29V(I)[I

    move-result-object p2

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/p028/c;->ez8ak29V(I)[I

    move-result-object v1

    invoke-static {}, Lcom/e39/ak/e39ibus/app/p028/c;->do84BxL1nR()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/e39/ak/e39ibus/app/p028/c;->m([ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Lcom/e39/ak/e39ibus/app/p028/c;->m([ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/e39/ak/e39ibus/app/p028/f;->g:Ljava/lang/String;

    .line 15
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    .line 16
    iget-object p2, p1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/h;->k:Ljava/lang/String;

    .line 17
    iget p1, p1, Landroid/content/pm/PackageInfo;->versionCode:I

    iput p1, p0, Lcom/e39/ak/e39ibus/app/p028/h;->l:I

    .line 18
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 19
    sget-object p2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5e38e938230125L    # 3.709103446744822E-90

    .line 20
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    sget-object p2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5e38eb38230125L    # 3.7091071920859057E-90

    .line 22
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    sget-object p2, Landroid/os/Build;->SERIAL:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 25
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h;->m:Ljava/lang/String;

    .line 26
    sget-object p1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    .line 27
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 28
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v1, 0x2d5e38e538230125L    # 3.7090959560626544E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h;->n:Ljava/lang/String;

    const-wide p1, 0x2d5e38e738230125L    # 3.709099701403738E-90

    .line 29
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h;->i:Ljava/lang/String;

    const-wide p1, 0x2d5e38e638230125L    # 3.7090978287331963E-90

    .line 30
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h;->j:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 31
    invoke-virtual {p1}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method static synthetic a(Lcom/e39/ak/e39ibus/app/p028/h;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/p028/h;->i:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic b(Lcom/e39/ak/e39ibus/app/p028/h;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/p028/h;->k:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic c(Lcom/e39/ak/e39ibus/app/p028/h;)I
    .locals 0

    .line 1
    iget p0, p0, Lcom/e39/ak/e39ibus/app/p028/h;->l:I

    return p0
.end method

.method static synthetic d(Lcom/e39/ak/e39ibus/app/p028/h;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/p028/h;->m:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic e(Lcom/e39/ak/e39ibus/app/p028/h;Lcom/e39/ak/e39ibus/app/p028/b;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/p028/h;->h(Lcom/e39/ak/e39ibus/app/p028/b;)V

    return-void
.end method

.method private h(Lcom/e39/ak/e39ibus/app/p028/b;)V
    .locals 3

    .line 1
    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p028/b;->h()Ljava/lang/String;

    move-result-object v0

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/h;->e:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_2

    .line 3
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const-wide v1, 0x2d5e38a338230125L    # 3.7089723598068905E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/h;->e:Landroid/app/Activity;

    new-instance v2, Lcom/e39/ak/e39ibus/app/p028/h$e;

    invoke-direct {v2, p0, p1}, Lcom/e39/ak/e39ibus/app/p028/h$e;-><init>(Lcom/e39/ak/e39ibus/app/p028/h;Lcom/e39/ak/e39ibus/app/p028/b;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 5
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/h;->a:Ljava/lang/String;

    goto :goto_0

    .line 6
    :cond_0
    iget-boolean p1, p0, Lcom/e39/ak/e39ibus/app/p028/h;->b:Z

    if-nez p1, :cond_1

    .line 7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h;->e:Landroid/app/Activity;

    new-instance v0, Lcom/e39/ak/e39ibus/app/p028/h$f;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/p028/h$f;-><init>(Lcom/e39/ak/e39ibus/app/p028/h;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    const/4 p1, 0x0

    .line 8
    iput-boolean p1, p0, Lcom/e39/ak/e39ibus/app/p028/h;->b:Z

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public f()V
    .locals 4

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120493

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e38a938230125L    # 3.708983595830142E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f12058d

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f12051e

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e38ab38230125L    # 3.7089873411712256E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    const v3, 0x7f1200b1

    .line 4
    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e38a538230125L    # 3.7089761051479743E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/h;->k:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 5
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-wide v1, 0x2d5e38a638230125L    # 3.708977977818516E-90

    .line 6
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/p028/h$d;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/p028/h$d;-><init>(Lcom/e39/ak/e39ibus/app/p028/h;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 7
    :try_start_0
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public g(Lcom/e39/ak/e39ibus/app/p028/b;)V
    .locals 8

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    const/4 v1, 0x1

    .line 3
    iput-boolean v1, p0, Lcom/e39/ak/e39ibus/app/p028/h;->c:Z

    .line 4
    iget-boolean v1, p0, Lcom/e39/ak/e39ibus/app/p028/h;->h:Z

    const v2, 0x7f120324

    const v3, 0x7f1200b1

    const v4, 0x7f12058d

    const v5, 0x7f120493

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p028/b;->a()Ljava/lang/String;

    move-result-object v1

    const-wide v6, 0x2d5e38d138230125L    # 3.709058502651817E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5e38cc38230125L    # 3.7090491392991075E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f120041

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5e38c538230125L    # 3.7090360306053144E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    .line 7
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5e38c738230125L    # 3.709039775946398E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/p028/h;->k:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5e38c038230125L    # 3.709026667252605E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    .line 8
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e38bf38230125L    # 3.709024794582063E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p028/b;->d()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 9
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    goto/16 :goto_0

    .line 10
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5e38b838230125L    # 3.70901168588827E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 11
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f120519

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5e38ba38230125L    # 3.7090154312293537E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    .line 12
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5e38b438230125L    # 3.7090041952061025E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/p028/h;->k:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5e38b138230125L    # 3.708998577194477E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    .line 13
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e38ac38230125L    # 3.7089892138417674E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p028/b;->d()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 14
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    :goto_0
    const/high16 p1, 0x7f0e0000

    .line 15
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    .line 16
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f12058f

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/e39/ak/e39ibus/app/p028/h$b;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/p028/h$b;-><init>(Lcom/e39/ak/e39ibus/app/p028/h;)V

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 17
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f12058e

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/e39/ak/e39ibus/app/p028/h$c;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/p028/h$c;-><init>(Lcom/e39/ak/e39ibus/app/p028/h;)V

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 18
    :try_start_0
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public i()V
    .locals 4

    .line 1
    new-instance v0, Lcom/e39/ak/e39ibus/app/t0;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/h;->d:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/e39/ak/e39ibus/app/t0;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/h;->a:Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public j()V
    .locals 3

    const-wide v0, 0x2d5e38e138230125L    # 3.709088465380487E-90

    .line 1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e38d538230125L    # 3.7090659933339844E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->A:Z

    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/p028/h;->h:Z

    .line 3
    new-instance v0, Lcom/e39/ak/e39ibus/app/p028/h$g;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/e39/ak/e39ibus/app/p028/h$g;-><init>(Lcom/e39/ak/e39ibus/app/p028/h;Lcom/e39/ak/e39ibus/app/p028/h$a;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public k(Ljava/lang/String;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/h;->e:Landroid/app/Activity;

    new-instance v1, Lcom/e39/ak/e39ibus/app/p028/h$a;

    invoke-direct {v1, p0, p1}, Lcom/e39/ak/e39ibus/app/p028/h$a;-><init>(Lcom/e39/ak/e39ibus/app/p028/h;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

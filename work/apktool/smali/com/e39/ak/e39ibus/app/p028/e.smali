.class public Lcom/e39/ak/e39ibus/app/p028/e;
.super Ljava/lang/Object;
.source "FirmwareUpdateCheck.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/p028/e$h;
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

.field private h:Ljava/lang/String;

.field private i:Ljava/lang/String;

.field private j:I

.field private k:Ljava/lang/String;

.field private l:Ljava/lang/String;

.field private m:Ljava/lang/String;

.field private n:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0x2d5e345238230125L    # 3.7069030588581166E-90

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

    const-wide v0, 0x2d5e359838230125L    # 3.7075135494547685E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/e;->a:Ljava/lang/String;

    const/4 v0, 0x0

    .line 3
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/p028/e;->b:Z

    .line 4
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/p028/e;->c:Z

    .line 5
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e;->d:Landroid/content/Context;

    .line 6
    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/e;->e:Landroid/app/Activity;

    .line 7
    sget-object p2, Lcom/e39/ak/e39ibus/app/p028/f;->h:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/e;->f:Landroid/content/SharedPreferences;

    .line 8
    new-instance p2, Lcom/e39/ak/e39ibus/app/e1;

    invoke-direct {p2, p1}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/e;->g:Lcom/e39/ak/e39ibus/app/e1;

    const/4 p2, 0x2

    .line 9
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

    sput-object p2, Lcom/e39/ak/e39ibus/app/p028/f;->d:Ljava/lang/String;

    const/4 p2, 0x4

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

    sput-object p2, Lcom/e39/ak/e39ibus/app/p028/f;->e:Ljava/lang/String;

    const/4 p2, 0x3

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

    sput-object p2, Lcom/e39/ak/e39ibus/app/p028/f;->f:Ljava/lang/String;

    const/4 p2, 0x5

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

    sput-object p2, Lcom/e39/ak/e39ibus/app/p028/f;->g:Ljava/lang/String;

    .line 14
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    const-wide v0, 0x2d5e359b38230125L    # 3.707519167466394E-90

    .line 15
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/e;->i:Ljava/lang/String;

    .line 16
    iget p1, p1, Landroid/content/pm/PackageInfo;->versionCode:I

    iput p1, p0, Lcom/e39/ak/e39ibus/app/p028/e;->j:I

    .line 17
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 18
    sget-object p2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5e359a38230125L    # 3.707517294795852E-90

    .line 19
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    sget-object p2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5e359438230125L    # 3.707506058772601E-90

    .line 21
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    sget-object p2, Landroid/os/Build;->SERIAL:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 24
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e;->k:Ljava/lang/String;

    .line 25
    sget-object p1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    .line 26
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 27
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v1, 0x2d5e359638230125L    # 3.7075098041136847E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e;->l:Ljava/lang/String;

    const-wide p1, 0x2d5e359038230125L    # 3.7074985680904334E-90

    .line 28
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e;->h:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 29
    invoke-virtual {p1}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method static synthetic a(Lcom/e39/ak/e39ibus/app/p028/e;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/p028/e;->m:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic b(Lcom/e39/ak/e39ibus/app/p028/e;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e;->m:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic c(Lcom/e39/ak/e39ibus/app/p028/e;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/p028/e;->n:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic d(Lcom/e39/ak/e39ibus/app/p028/e;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e;->n:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic e(Lcom/e39/ak/e39ibus/app/p028/e;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/p028/e;->h:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic f(Lcom/e39/ak/e39ibus/app/p028/e;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/p028/e;->i:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic g(Lcom/e39/ak/e39ibus/app/p028/e;)I
    .locals 0

    .line 1
    iget p0, p0, Lcom/e39/ak/e39ibus/app/p028/e;->j:I

    return p0
.end method

.method static synthetic h(Lcom/e39/ak/e39ibus/app/p028/e;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/p028/e;->k:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic i(Lcom/e39/ak/e39ibus/app/p028/e;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/p028/e;->l:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic j(Lcom/e39/ak/e39ibus/app/p028/e;Lcom/e39/ak/e39ibus/app/p028/b;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/e39/ak/e39ibus/app/p028/e;->m(Lcom/e39/ak/e39ibus/app/p028/b;)V

    return-void
.end method

.method private m(Lcom/e39/ak/e39ibus/app/p028/b;)V
    .locals 5

    .line 1
    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p028/b;->i()Ljava/lang/String;

    move-result-object v0

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/e;->e:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_2

    .line 3
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const-wide v3, 0x2d5e346e38230125L    # 3.706955493633289E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/e;->e:Landroid/app/Activity;

    new-instance v3, Lcom/e39/ak/e39ibus/app/p028/e$d;

    invoke-direct {v3, p0, p1}, Lcom/e39/ak/e39ibus/app/p028/e$d;-><init>(Lcom/e39/ak/e39ibus/app/p028/e;Lcom/e39/ak/e39ibus/app/p028/b;)V

    invoke-virtual {v1, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 5
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/e;->a:Ljava/lang/String;

    goto :goto_0

    .line 6
    :cond_0
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/p028/e;->b:Z

    if-nez v0, :cond_1

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/e;->e:Landroid/app/Activity;

    new-instance v1, Lcom/e39/ak/e39ibus/app/p028/e$e;

    invoke-direct {v1, p0, p1}, Lcom/e39/ak/e39ibus/app/p028/e$e;-><init>(Lcom/e39/ak/e39ibus/app/p028/e;Lcom/e39/ak/e39ibus/app/p028/b;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 8
    :cond_1
    iput-boolean v2, p0, Lcom/e39/ak/e39ibus/app/p028/e;->b:Z

    .line 9
    :cond_2
    :goto_0
    iput-boolean v2, p0, Lcom/e39/ak/e39ibus/app/p028/e;->b:Z

    return-void
.end method


# virtual methods
.method public k(Lcom/e39/ak/e39ibus/app/p028/b;)V
    .locals 4

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/e;->d:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/e;->d:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    const/4 v1, 0x1

    .line 3
    iput-boolean v1, p0, Lcom/e39/ak/e39ibus/app/p028/e;->c:Z

    .line 4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v2, 0x2d5e346538230125L    # 3.7069386395984123E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/e;->d:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f12058d

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/e;->d:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f12011e

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e345f38230125L    # 3.706927403575161E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/e;->d:Landroid/content/Context;

    .line 6
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f1200b1

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e345938230125L    # 3.7069161675519097E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/e;->m:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e345a38230125L    # 3.7069180402224516E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/p028/e;->d:Landroid/content/Context;

    .line 7
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120324

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5e345138230125L    # 3.7069011861875747E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/p028/b;->e()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 8
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const/high16 p1, 0x7f0e0000

    .line 9
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    .line 10
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e;->d:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f12058f

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/e39/ak/e39ibus/app/p028/e$f;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/p028/e$f;-><init>(Lcom/e39/ak/e39ibus/app/p028/e;)V

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 11
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e;->d:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f12058e

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/e39/ak/e39ibus/app/p028/e$g;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/p028/e$g;-><init>(Lcom/e39/ak/e39ibus/app/p028/e;)V

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 12
    :try_start_0
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public l(Lcom/e39/ak/e39ibus/app/p028/b;)V
    .locals 3

    .line 1
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/e;->d:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v1, 0x2d5e347c38230125L    # 3.7069817110208754E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/e;->d:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12058d

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/e;->d:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12011d

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v1, 0x2d5e347638230125L    # 3.706970474997624E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/e;->d:Landroid/content/Context;

    .line 4
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1200b1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v1, 0x2d5e347038230125L    # 3.706959238974373E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/e;->m:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 5
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-wide v0, 0x2d5e346d38230125L    # 3.7069536209627473E-90

    .line 6
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/p028/e$c;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/p028/e$c;-><init>(Lcom/e39/ak/e39ibus/app/p028/e;)V

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 7
    :try_start_0
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public n()V
    .locals 3

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    if-eqz v0, :cond_0

    const-wide v0, 0x2d5e359338230125L    # 3.707504186102059E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x2d5e358738230125L    # 3.7074817140555565E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/e39/ak/e39ibus/app/p028/e$a;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/p028/e$a;-><init>(Lcom/e39/ak/e39ibus/app/p028/e;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 4
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_0
    return-void
.end method

.method public o(Ljava/lang/String;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/p028/e;->e:Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 2
    new-instance v1, Lcom/e39/ak/e39ibus/app/p028/e$b;

    invoke-direct {v1, p0, p1}, Lcom/e39/ak/e39ibus/app/p028/e$b;-><init>(Lcom/e39/ak/e39ibus/app/p028/e;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

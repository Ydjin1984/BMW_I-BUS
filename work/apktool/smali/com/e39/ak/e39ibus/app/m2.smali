.class public Lcom/e39/ak/e39ibus/app/m2;
.super Ljava/lang/Object;
.source "PDCCoding.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/m2$f;,
        Lcom/e39/ak/e39ibus/app/m2$e;
    }
.end annotation


# static fields
.field static a:Z = false

.field static b:I = -0x1

.field static c:I = -0x1


# instance fields
.field final d:Ljava/lang/String;

.field final e:Ljava/lang/String;

.field f:Landroid/content/Context;

.field g:Lcom/e39/ak/e39ibus/app/m2$e;

.field h:I

.field i:Lcom/e39/ak/e39ibus/app/m2$f;

.field j:Ljava/lang/StringBuilder;

.field k:Z

.field l:Z

.field m:Z

.field n:Z

.field o:Z

.field p:Z

.field q:I

.field r:Ljava/lang/StringBuilder;

.field s:Lcom/e39/ak/e39ibus/app/e1;

.field t:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "PDC_CODING_DATA_BACKUP"

    .line 2
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/m2;->d:Ljava/lang/String;

    const-string v0, "PDC_LAST_CODING_DATA"

    .line 3
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/m2;->e:Ljava/lang/String;

    const/4 v0, 0x0

    .line 4
    iput v0, p0, Lcom/e39/ak/e39ibus/app/m2;->h:I

    .line 5
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/m2;->k:Z

    .line 6
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/m2;->l:Z

    .line 7
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/m2;->m:Z

    .line 8
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/m2;->n:Z

    .line 9
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/m2;->o:Z

    .line 10
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/m2;->p:Z

    .line 11
    iput v0, p0, Lcom/e39/ak/e39ibus/app/m2;->q:I

    .line 12
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/m2;->r:Ljava/lang/StringBuilder;

    .line 13
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/m2;->t:Z

    .line 14
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/m2;->f:Landroid/content/Context;

    .line 15
    new-instance p1, Lcom/e39/ak/e39ibus/app/e1;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/m2;->f:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/m2;->s:Lcom/e39/ak/e39ibus/app/e1;

    .line 16
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/m2;->j:Ljava/lang/StringBuilder;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/m2;->s:Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {v0, p1}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    return-void
.end method

.method b()V
    .locals 3

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/m2;->f:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/m2;->f:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12003f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/m2;->f:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120040

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/m2;->f:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12058f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/m2$a;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/m2$a;-><init>(Lcom/e39/ak/e39ibus/app/m2;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 5
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/m2;->f:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12058e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/m2$b;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/m2$b;-><init>(Lcom/e39/ak/e39ibus/app/m2;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 6
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method c()V
    .locals 3

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/m2;->f:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/m2;->f:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120399

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/m2;->f:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12039a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/m2;->f:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12058f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/m2$c;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/m2$c;-><init>(Lcom/e39/ak/e39ibus/app/m2;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 5
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/m2;->f:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12058e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/m2$d;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/m2$d;-><init>(Lcom/e39/ak/e39ibus/app/m2;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 6
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public d([I)I
    .locals 9

    .line 1
    sget v0, Lcom/e39/ak/e39ibus/app/m2;->b:I

    const/4 v1, 0x4

    aget v2, p1, v1

    const-string v3, ""

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ge v0, v2, :cond_2

    move-object v2, v3

    const/4 v0, 0x0

    .line 2
    :goto_0
    array-length v6, p1

    if-ge v0, v6, :cond_1

    .line 3
    aget v6, p1, v0

    invoke-static {v6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v6

    .line 4
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-ne v7, v5, :cond_0

    .line 5
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "0"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 6
    :cond_0
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 7
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/m2;->r:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/m2;->r:Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    :cond_2
    aget v0, p1, v1

    sput v0, Lcom/e39/ak/e39ibus/app/m2;->b:I

    .line 10
    sget v2, Lcom/e39/ak/e39ibus/app/m2;->c:I

    if-lt v2, v5, :cond_c

    const/4 v6, 0x3

    if-gt v2, v6, :cond_c

    if-nez v0, :cond_c

    .line 11
    iput-boolean v5, p0, Lcom/e39/ak/e39ibus/app/m2;->k:Z

    .line 12
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/m2;->r:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/m2;->f:Landroid/content/Context;

    const-string v7, "PDC_LAST_CODING_DATA"

    invoke-virtual {p0, v0, v2, v7}, Lcom/e39/ak/e39ibus/app/m2;->h(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V

    .line 13
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/m2;->r:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    invoke-virtual {v0, v4, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 14
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/m2;->f:Landroid/content/Context;

    const-string v2, "PDC_CODING_DATA_BACKUP"

    invoke-virtual {p0, v0, v2}, Lcom/e39/ak/e39ibus/app/m2;->g(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, -0x1

    .line 15
    sput v2, Lcom/e39/ak/e39ibus/app/m2;->b:I

    .line 16
    invoke-static {v0, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 17
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/m2;->b()V

    :cond_3
    const/4 v0, 0x6

    .line 18
    aget v0, p1, v0

    const/4 v2, 0x2

    .line 19
    invoke-static {v0, v5, v2}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v3

    if-ne v3, v5, :cond_4

    .line 20
    iput-boolean v5, p0, Lcom/e39/ak/e39ibus/app/m2;->p:Z

    goto :goto_1

    .line 21
    :cond_4
    iput-boolean v4, p0, Lcom/e39/ak/e39ibus/app/m2;->p:Z

    .line 22
    :goto_1
    invoke-static {v0, v5, v5}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v3

    if-ne v3, v5, :cond_5

    .line 23
    iput-boolean v5, p0, Lcom/e39/ak/e39ibus/app/m2;->l:Z

    goto :goto_2

    .line 24
    :cond_5
    iput-boolean v4, p0, Lcom/e39/ak/e39ibus/app/m2;->l:Z

    .line 25
    :goto_2
    invoke-static {v0, v5, v4}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v3

    if-ne v3, v5, :cond_6

    .line 26
    iput-boolean v5, p0, Lcom/e39/ak/e39ibus/app/m2;->m:Z

    goto :goto_3

    .line 27
    :cond_6
    iput-boolean v4, p0, Lcom/e39/ak/e39ibus/app/m2;->m:Z

    .line 28
    :goto_3
    invoke-static {v0, v4, v6}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v3

    if-ne v3, v5, :cond_7

    .line 29
    iput-boolean v5, p0, Lcom/e39/ak/e39ibus/app/m2;->n:Z

    goto :goto_4

    .line 30
    :cond_7
    iput-boolean v4, p0, Lcom/e39/ak/e39ibus/app/m2;->n:Z

    .line 31
    :goto_4
    invoke-static {v0, v4, v2}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v5, :cond_8

    .line 32
    iput-boolean v5, p0, Lcom/e39/ak/e39ibus/app/m2;->o:Z

    goto :goto_5

    .line 33
    :cond_8
    iput-boolean v4, p0, Lcom/e39/ak/e39ibus/app/m2;->o:Z

    .line 34
    :goto_5
    sget v0, Lcom/e39/ak/e39ibus/app/m2;->c:I

    if-ne v0, v6, :cond_c

    const/16 v0, 0x16

    .line 35
    aget v0, p1, v0

    .line 36
    invoke-static {v0, v5, v6}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v3

    if-ne v3, v5, :cond_9

    .line 37
    iget v3, p0, Lcom/e39/ak/e39ibus/app/m2;->q:I

    add-int/2addr v3, v5

    iput v3, p0, Lcom/e39/ak/e39ibus/app/m2;->q:I

    goto :goto_6

    .line 38
    :cond_9
    iget v3, p0, Lcom/e39/ak/e39ibus/app/m2;->q:I

    add-int/2addr v3, v4

    iput v3, p0, Lcom/e39/ak/e39ibus/app/m2;->q:I

    .line 39
    :goto_6
    invoke-static {v0, v5, v2}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v3

    if-ne v3, v5, :cond_a

    .line 40
    iget v3, p0, Lcom/e39/ak/e39ibus/app/m2;->q:I

    add-int/2addr v3, v2

    iput v3, p0, Lcom/e39/ak/e39ibus/app/m2;->q:I

    goto :goto_7

    .line 41
    :cond_a
    iget v2, p0, Lcom/e39/ak/e39ibus/app/m2;->q:I

    add-int/2addr v2, v4

    iput v2, p0, Lcom/e39/ak/e39ibus/app/m2;->q:I

    .line 42
    :goto_7
    invoke-static {v0, v5, v5}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v5, :cond_b

    .line 43
    iget v0, p0, Lcom/e39/ak/e39ibus/app/m2;->q:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/e39/ak/e39ibus/app/m2;->q:I

    goto :goto_8

    .line 44
    :cond_b
    iget v0, p0, Lcom/e39/ak/e39ibus/app/m2;->q:I

    add-int/2addr v0, v4

    iput v0, p0, Lcom/e39/ak/e39ibus/app/m2;->q:I

    .line 45
    :cond_c
    :goto_8
    aget p1, p1, v1

    return p1
.end method

.method public e()V
    .locals 3

    .line 1
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/m2;->f:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "PDC_CODING_DATA_BACKUP"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/m2;->f:Landroid/content/Context;

    const v1, 0x7f1200e3

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/e39/ak/e39ibus/app/m2;->a(Ljava/lang/String;)V

    goto :goto_0

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/m2;->f:Landroid/content/Context;

    const v1, 0x7f120328

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/e39/ak/e39ibus/app/m2;->a(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public f([I)V
    .locals 9

    .line 1
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    aget v3, p1, v2

    const/4 v4, 0x6

    new-array v4, v4, [I

    const/16 v5, 0x3f

    aput v5, v4, v1

    const/4 v5, 0x1

    const/4 v6, 0x4

    aput v6, v4, v5

    const/4 v7, 0x2

    const/16 v8, 0x60

    aput v8, v4, v7

    const/4 v7, 0x3

    const/16 v8, 0x8

    aput v8, v4, v7

    aput v3, v4, v6

    const/4 v3, 0x5

    aput v1, v4, v3

    .line 2
    sput-boolean v5, Lcom/e39/ak/e39ibus/app/o1;->J1:Z

    .line 3
    invoke-static {v4}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v3

    .line 4
    :cond_0
    sget-boolean v4, Lcom/e39/ak/e39ibus/app/o1;->J1:Z

    if-eqz v4, :cond_1

    .line 5
    invoke-static {v3, v5}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    const-wide/16 v6, 0x64

    .line 6
    :try_start_0
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v4

    .line 7
    invoke-virtual {v4}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 8
    :goto_1
    iget v4, p0, Lcom/e39/ak/e39ibus/app/m2;->h:I

    add-int/2addr v4, v5

    iput v4, p0, Lcom/e39/ak/e39ibus/app/m2;->h:I

    const/16 v6, 0xa

    if-ne v4, v6, :cond_0

    .line 9
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/m2;->f:Landroid/content/Context;

    const v4, 0x7f120395

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/e39/ak/e39ibus/app/m2;->a(Ljava/lang/String;)V

    .line 10
    iput v1, p0, Lcom/e39/ak/e39ibus/app/m2;->h:I

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public g(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1
    :try_start_0
    invoke-virtual {p1, p2}, Landroid/content/Context;->openFileInput(Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    const/4 p1, 0x0

    .line 3
    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :cond_0

    .line 4
    new-instance v0, Ljava/io/InputStreamReader;

    invoke-direct {v0, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 5
    new-instance p1, Ljava/io/BufferedReader;

    invoke-direct {p1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 6
    :goto_1
    :try_start_1
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 7
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    .line 8
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 9
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 10
    :cond_0
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public h(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V
    .locals 6

    :try_start_0
    const-string v0, "/"

    .line 1
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 3
    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_1

    .line 4
    aget-object v3, p1, v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x8

    if-le v3, v4, :cond_0

    .line 5
    aget-object v3, p1, v2

    aget-object v5, p1, v2

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x2

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n"

    .line 6
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 7
    :cond_1
    new-instance p1, Ljava/io/OutputStreamWriter;

    invoke-virtual {p2, p3, v1}, Landroid/content/Context;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    .line 8
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 9
    invoke-virtual {p1}, Ljava/io/OutputStreamWriter;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/StringIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 10
    :goto_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 11
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/m2;->f:Landroid/content/Context;

    const p2, 0x7f120111

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/m2;->a(Ljava/lang/String;)V

    :goto_2
    return-void
.end method

.method public i()V
    .locals 1

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/m2;->l:Z

    .line 2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/m2;->m:Z

    .line 3
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/m2;->n:Z

    .line 4
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/m2;->o:Z

    .line 5
    iput v0, p0, Lcom/e39/ak/e39ibus/app/m2;->q:I

    .line 6
    new-instance v0, Lcom/e39/ak/e39ibus/app/m2$e;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/m2$e;-><init>(Lcom/e39/ak/e39ibus/app/m2;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/m2;->g:Lcom/e39/ak/e39ibus/app/m2$e;

    .line 7
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method j()V
    .locals 1

    .line 1
    new-instance v0, Lcom/e39/ak/e39ibus/app/m2$f;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/m2$f;-><init>(Lcom/e39/ak/e39ibus/app/m2;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/m2;->i:Lcom/e39/ak/e39ibus/app/m2$f;

    .line 2
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

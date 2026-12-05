.class public Lcom/e39/ak/e39ibus/app/b1/c;
.super Ljava/lang/Object;
.source "CodingDataLCM.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/b1/c$g;,
        Lcom/e39/ak/e39ibus/app/b1/c$f;,
        Lcom/e39/ak/e39ibus/app/b1/c$e;
    }
.end annotation


# static fields
.field public static a:Z = false

.field public static b:I = -0x1


# instance fields
.field A:Lcom/e39/ak/e39ibus/app/b1/c$g;

.field B:Z

.field C:I

.field D:Lcom/e39/ak/e39ibus/app/e1;

.field final c:Ljava/lang/String;

.field final d:Ljava/lang/String;

.field public e:Ljava/lang/String;

.field public f:I

.field g:Landroid/content/Context;

.field h:Lcom/e39/ak/e39ibus/app/b1/c$f;

.field i:I

.field j:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public k:Z

.field public l:Z

.field public m:I

.field n:I

.field public o:I

.field public p:I

.field public q:Z

.field public r:Z

.field public s:Z

.field public t:Z

.field public u:Z

.field public v:Z

.field public w:I

.field x:I

.field y:I

.field z:Ljava/lang/StringBuilder;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "LCM_CODING_DATA_BACKUP"

    .line 2
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->c:Ljava/lang/String;

    const-string v0, "LCM_LAST_CODING_DATA"

    .line 3
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->d:Ljava/lang/String;

    const-string v0, ""

    .line 4
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->e:Ljava/lang/String;

    const/4 v0, 0x0

    .line 5
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->f:I

    const/4 v1, 0x1

    .line 6
    iput v1, p0, Lcom/e39/ak/e39ibus/app/b1/c;->i:I

    .line 7
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->k:Z

    .line 8
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->l:Z

    .line 9
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->m:I

    const/16 v1, 0xff

    .line 10
    iput v1, p0, Lcom/e39/ak/e39ibus/app/b1/c;->n:I

    .line 11
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->o:I

    .line 12
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->p:I

    .line 13
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->q:Z

    .line 14
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->r:Z

    .line 15
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->s:Z

    .line 16
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->t:Z

    .line 17
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->u:Z

    .line 18
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->v:Z

    .line 19
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->w:I

    .line 20
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->x:I

    .line 21
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->y:I

    .line 22
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/c;->z:Ljava/lang/StringBuilder;

    .line 23
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->B:Z

    .line 24
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->C:I

    .line 25
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    .line 26
    new-instance p1, Lcom/e39/ak/e39ibus/app/e1;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/c;->D:Lcom/e39/ak/e39ibus/app/e1;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->D:Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {v0, p1}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    return-void
.end method

.method b()V
    .locals 3

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12003f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120040

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12058f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/b1/c$a;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/b1/c$a;-><init>(Lcom/e39/ak/e39ibus/app/b1/c;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 5
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12058e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/b1/c$b;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/b1/c$b;-><init>(Lcom/e39/ak/e39ibus/app/b1/c;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 6
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public c()V
    .locals 3

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120399

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12039a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12058f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/b1/c$c;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/b1/c$c;-><init>(Lcom/e39/ak/e39ibus/app/b1/c;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 5
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12058e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/b1/c$d;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/b1/c$d;-><init>(Lcom/e39/ak/e39ibus/app/b1/c;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 6
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method d([IZ)V
    .locals 19

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 1
    :try_start_0
    array-length v2, v0

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    const/4 v4, 0x5

    invoke-static {v0, v4, v2}, Ljava/util/Arrays;->copyOfRange([III)[I

    move-result-object v2

    const/4 v5, 0x4

    .line 2
    aget v6, v0, v5

    .line 3
    sget v7, Lcom/e39/ak/e39ibus/app/b1/c;->b:I
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v8, ""

    const/4 v9, 0x0

    if-ge v7, v6, :cond_2

    move-object v10, v8

    const/4 v7, 0x0

    .line 4
    :goto_0
    :try_start_1
    array-length v11, v0

    if-ge v7, v11, :cond_1

    .line 5
    aget v11, v0, v7

    invoke-static {v11}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v11

    .line 6
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    if-ne v12, v3, :cond_0

    .line 7
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "0"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 8
    :cond_0
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 9
    :cond_1
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->z:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 10
    :cond_2
    sput v6, Lcom/e39/ak/e39ibus/app/b1/c;->b:I

    const-string v0, "Read Coding"

    .line 11
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v1, Lcom/e39/ak/e39ibus/app/b1/c;->e:Ljava/lang/String;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, v1, Lcom/e39/ak/e39ibus/app/b1/c;->f:I

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 12
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->e:Ljava/lang/String;

    const-string v7, "LCM"

    invoke-virtual {v0, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/16 v7, 0x14

    const/16 v10, 0x18

    const/16 v11, 0xf

    const/4 v12, 0x2

    const/4 v13, 0x3

    if-eqz v0, :cond_11

    if-nez v6, :cond_11

    .line 13
    iget v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->f:I

    const/16 v5, 0x1c

    const/16 v6, 0x1b

    const/16 v14, 0x1a

    const/16 v15, 0x11

    const/16 v16, 0x10

    const/16 v17, 0xe

    const/16 v18, 0x13

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    goto/16 :goto_1

    .line 14
    :pswitch_0
    aget v0, v2, v9

    invoke-static {v0, v9, v13}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_3

    .line 15
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->r:Z

    .line 16
    :cond_3
    aget v0, v2, v4

    invoke-static {v0, v3, v13}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_4

    .line 17
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->k:Z

    .line 18
    :cond_4
    aget v0, v2, v17

    iput v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->m:I

    .line 19
    aget v0, v2, v11

    iput v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->n:I

    .line 20
    aget v0, v2, v16

    iput v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->o:I

    .line 21
    aget v0, v2, v15

    iput v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->p:I

    .line 22
    aget v0, v2, v18

    invoke-static {v0, v3, v3}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_5

    .line 23
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->l:Z

    .line 24
    :cond_5
    aget v0, v2, v18

    invoke-static {v0, v3, v9}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_6

    .line 25
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->s:Z

    .line 26
    :cond_6
    aget v0, v2, v18

    invoke-static {v0, v9, v12}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_7

    .line 27
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->q:Z

    .line 28
    :cond_7
    aget v0, v2, v7

    invoke-static {v0, v3, v3}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_8

    .line 29
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->t:Z

    :cond_8
    const/16 v0, 0x16

    .line 30
    aget v0, v2, v0

    invoke-static {v0, v9, v9}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_9

    .line 31
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->u:Z

    .line 32
    :cond_9
    aget v0, v2, v10

    invoke-static {v0, v3, v12}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_a

    .line 33
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->v:Z

    .line 34
    :cond_a
    aget v0, v2, v14

    iput v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->w:I

    .line 35
    aget v0, v2, v6

    iput v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->x:I

    .line 36
    aget v0, v2, v5

    iput v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->y:I

    .line 37
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/b1/c$e;->d(I)V

    .line 38
    iget v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->x:I

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/b1/c$e;->c(I)Z

    goto/16 :goto_1

    .line 39
    :pswitch_1
    aget v0, v2, v9

    invoke-static {v0, v9, v13}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_b

    .line 40
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->r:Z

    .line 41
    :cond_b
    aget v0, v2, v4

    invoke-static {v0, v3, v13}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_c

    .line 42
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->k:Z

    .line 43
    :cond_c
    aget v0, v2, v17

    iput v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->m:I

    .line 44
    aget v0, v2, v11

    iput v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->n:I

    .line 45
    aget v0, v2, v16

    iput v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->o:I

    .line 46
    aget v0, v2, v15

    iput v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->p:I

    .line 47
    aget v0, v2, v18

    invoke-static {v0, v3, v3}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_d

    .line 48
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->l:Z

    .line 49
    :cond_d
    aget v0, v2, v18

    invoke-static {v0, v3, v9}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_e

    .line 50
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->s:Z

    .line 51
    :cond_e
    aget v0, v2, v18

    invoke-static {v0, v9, v12}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_f

    .line 52
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->q:Z

    .line 53
    :cond_f
    aget v0, v2, v14

    iput v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->w:I

    .line 54
    aget v0, v2, v6

    iput v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->x:I

    .line 55
    aget v0, v2, v5

    iput v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->y:I

    .line 56
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/b1/c$e;->d(I)V

    .line 57
    iget v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->x:I

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/b1/c$e;->c(I)Z

    goto/16 :goto_1

    .line 58
    :pswitch_2
    aget v0, v2, v4

    invoke-static {v0, v3, v13}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_10

    .line 59
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->k:Z

    .line 60
    :cond_10
    aget v0, v2, v4

    invoke-static {v0, v3, v12}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_21

    .line 61
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->l:Z

    goto/16 :goto_1

    .line 62
    :pswitch_3
    aget v0, v2, v4

    invoke-static {v0, v3, v13}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_21

    .line 63
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->k:Z

    goto/16 :goto_1

    .line 64
    :cond_11
    iget v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->f:I

    const/16 v14, 0x24

    const/16 v15, 0x31

    if-le v0, v14, :cond_1b

    if-ge v0, v15, :cond_1b

    if-nez v6, :cond_1b

    const/16 v5, 0x30

    const/16 v6, 0xb

    if-eq v0, v5, :cond_16

    packed-switch v0, :pswitch_data_2

    goto/16 :goto_1

    .line 65
    :pswitch_4
    aget v0, v2, v3

    invoke-static {v0, v9, v3}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-eq v0, v3, :cond_12

    .line 66
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->r:Z

    .line 67
    :cond_12
    aget v0, v2, v12

    invoke-static {v0, v9, v9}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-eq v0, v3, :cond_13

    .line 68
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->q:Z

    .line 69
    :cond_13
    aget v0, v2, v4

    invoke-static {v0, v3, v13}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_14

    .line 70
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->k:Z

    .line 71
    :cond_14
    aget v0, v2, v4

    invoke-static {v0, v3, v12}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_15

    .line 72
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->l:Z

    .line 73
    :cond_15
    aget v0, v2, v11

    iput v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->w:I

    .line 74
    aget v0, v2, v6

    iput v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->x:I

    .line 75
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/b1/c$e;->c(I)Z

    goto/16 :goto_1

    .line 76
    :cond_16
    :pswitch_5
    aget v0, v2, v3

    invoke-static {v0, v9, v3}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-eq v0, v3, :cond_17

    .line 77
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->r:Z

    .line 78
    :cond_17
    aget v0, v2, v12

    invoke-static {v0, v9, v9}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-eq v0, v3, :cond_18

    .line 79
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->q:Z

    .line 80
    :cond_18
    aget v0, v2, v4

    invoke-static {v0, v3, v13}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_19

    .line 81
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->k:Z

    .line 82
    :cond_19
    aget v0, v2, v4

    invoke-static {v0, v3, v12}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_1a

    .line 83
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->l:Z

    .line 84
    :cond_1a
    aget v0, v2, v11

    iput v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->w:I

    .line 85
    aget v0, v2, v6

    iput v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->x:I

    .line 86
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/b1/c$e;->c(I)Z

    .line 87
    aget v0, v2, v4

    invoke-static {v0, v3, v9}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_21

    .line 88
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->s:Z

    goto :goto_1

    :cond_1b
    if-lt v0, v15, :cond_21

    if-ne v6, v12, :cond_21

    .line 89
    aget v0, v2, v13

    invoke-static {v0, v9, v13}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_1c

    .line 90
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->l:Z

    .line 91
    :cond_1c
    aget v0, v2, v5

    invoke-static {v0, v3, v13}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_1d

    aget v0, v2, v10

    invoke-static {v0, v3, v9}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_1d

    .line 92
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->q:Z

    .line 93
    :cond_1d
    aget v0, v2, v4

    invoke-static {v0, v9, v13}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_1e

    aget v0, v2, v4

    invoke-static {v0, v9, v12}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_1e

    .line 94
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->k:Z

    .line 95
    :cond_1e
    aget v0, v2, v4

    invoke-static {v0, v3, v9}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_1f

    .line 96
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->s:Z

    :cond_1f
    const/4 v0, 0x7

    .line 97
    aget v0, v2, v0

    iput v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->m:I

    const/16 v0, 0xc

    .line 98
    aget v0, v2, v0

    iput v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->w:I

    const/16 v0, 0xd

    .line 99
    aget v0, v2, v0

    iput v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->x:I

    .line 100
    aget v0, v2, v10

    invoke-static {v0, v9, v13}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_20

    .line 101
    iput-boolean v3, v1, Lcom/e39/ak/e39ibus/app/b1/c;->r:Z

    .line 102
    :cond_20
    iget v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->x:I

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/b1/c$e;->c(I)Z

    .line 103
    sget v0, Lcom/e39/ak/e39ibus/app/b1/c$e;->a:I

    .line 104
    sget v2, Lcom/e39/ak/e39ibus/app/b1/c$e;->h:I

    sput v2, Lcom/e39/ak/e39ibus/app/b1/c$e;->a:I

    .line 105
    sget v2, Lcom/e39/ak/e39ibus/app/b1/c$e;->e:I

    sput v2, Lcom/e39/ak/e39ibus/app/b1/c$e;->h:I

    .line 106
    sput v0, Lcom/e39/ak/e39ibus/app/b1/c$e;->e:I

    .line 107
    :cond_21
    :goto_1
    iget v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->f:I

    if-lt v0, v7, :cond_22

    const/16 v2, 0x37

    if-gt v0, v2, :cond_22

    if-nez p2, :cond_22

    .line 108
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->z:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    const-string v3, "LCM_LAST_CODING_DATA"

    invoke-virtual {v1, v0, v2, v3}, Lcom/e39/ak/e39ibus/app/b1/c;->j(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V

    .line 109
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->z:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    invoke-virtual {v0, v9, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    const/4 v0, -0x1

    .line 110
    sput v0, Lcom/e39/ak/e39ibus/app/b1/c;->b:I

    .line 111
    iget-object v0, v1, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    const-string v2, "LCM_CODING_DATA_BACKUP"

    invoke-virtual {v1, v0, v2}, Lcom/e39/ak/e39ibus/app/b1/c;->i(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 112
    invoke-static {v0, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 113
    invoke-virtual/range {p0 .. p0}, Lcom/e39/ak/e39ibus/app/b1/c;->b()V
    :try_end_1
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 114
    invoke-virtual {v0}, Ljava/lang/ArrayIndexOutOfBoundsException;->printStackTrace()V

    :cond_22
    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x14
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x20
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x25
        :pswitch_4
        :pswitch_4
        :pswitch_5
        :pswitch_5
        :pswitch_5
    .end packed-switch
.end method

.method public e()V
    .locals 3

    .line 1
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "LCM_CODING_DATA_BACKUP"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    const v1, 0x7f1200e3

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/e39/ak/e39ibus/app/b1/c;->a(Ljava/lang/String;)V

    goto :goto_0

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    const v1, 0x7f120328

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/e39/ak/e39ibus/app/b1/c;->a(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public f([I)V
    .locals 2

    const/4 v0, 0x4

    .line 1
    aget v1, p1, v0

    if-eqz v1, :cond_0

    aget v0, p1, v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, p1, v0}, Lcom/e39/ak/e39ibus/app/b1/c;->d([IZ)V

    .line 3
    :cond_1
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/c;->j:Ljava/util/ArrayList;

    return-void
.end method

.method public g()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    const-string v1, "LCM_LAST_CODING_DATA"

    invoke-virtual {p0, v0, v1}, Lcom/e39/ak/e39ibus/app/b1/c;->i(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    .line 2
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 3
    aget-object v0, v0, v1

    .line 4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "3F00D009"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "00"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->i(Ljava/lang/String;)[I

    move-result-object v0

    .line 6
    iget v2, p0, Lcom/e39/ak/e39ibus/app/b1/c;->f:I

    const/4 v3, 0x4

    const/16 v4, 0x31

    if-lt v2, v4, :cond_0

    const/4 v2, 0x2

    .line 7
    aput v2, v0, v3

    goto :goto_0

    .line 8
    :cond_0
    aput v1, v0, v3

    :goto_0
    const/4 v2, 0x1

    .line 9
    invoke-virtual {p0, v0, v2}, Lcom/e39/ak/e39ibus/app/b1/c;->d([IZ)V

    .line 10
    iput-boolean v1, p0, Lcom/e39/ak/e39ibus/app/b1/c;->k:Z

    .line 11
    iput-boolean v1, p0, Lcom/e39/ak/e39ibus/app/b1/c;->q:Z

    .line 12
    iput-boolean v1, p0, Lcom/e39/ak/e39ibus/app/b1/c;->s:Z

    .line 13
    iput-boolean v1, p0, Lcom/e39/ak/e39ibus/app/b1/c;->t:Z

    .line 14
    iput-boolean v1, p0, Lcom/e39/ak/e39ibus/app/b1/c;->r:Z

    const/16 v0, 0x40

    .line 15
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->p:I

    const/16 v0, 0x4e

    .line 16
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->o:I

    .line 17
    iput v1, p0, Lcom/e39/ak/e39ibus/app/b1/c;->m:I

    .line 18
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/b1/c;->l()V

    return-void
.end method

.method h(I)[I
    .locals 5

    const/4 v0, 0x6

    new-array v0, v0, [I

    const/16 v1, 0x3f

    const/4 v2, 0x0

    aput v1, v0, v2

    const/4 v1, 0x1

    const/4 v3, 0x4

    aput v3, v0, v1

    const/4 v1, 0x2

    const/16 v4, 0xd0

    aput v4, v0, v1

    const/4 v1, 0x3

    const/16 v4, 0x8

    aput v4, v0, v1

    aput p1, v0, v3

    const/4 p1, 0x5

    aput v2, v0, p1

    .line 1
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object p1

    return-object p1
.end method

.method public i(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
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

.method public j(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V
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
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    const p2, 0x7f120111

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/b1/c;->a(Ljava/lang/String;)V

    :goto_2
    return-void
.end method

.method public k()V
    .locals 2

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->k:Z

    .line 2
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->l:Z

    .line 3
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->m:I

    .line 4
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->n:I

    .line 5
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->o:I

    .line 6
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->p:I

    .line 7
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->q:Z

    .line 8
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->r:Z

    .line 9
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->s:Z

    .line 10
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->t:Z

    .line 11
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->u:Z

    .line 12
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->v:Z

    .line 13
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->w:I

    .line 14
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->x:I

    const/4 v0, -0x1

    .line 15
    sput v0, Lcom/e39/ak/e39ibus/app/b1/c;->b:I

    .line 16
    new-instance v0, Lcom/e39/ak/e39ibus/app/b1/c$f;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/b1/c$f;-><init>(Lcom/e39/ak/e39ibus/app/b1/c;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->h:Lcom/e39/ak/e39ibus/app/b1/c$f;

    const/4 v1, 0x1

    .line 17
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/c1;->c0:Z

    .line 18
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public l()V
    .locals 2

    .line 1
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "writeLCM"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2
    new-instance v0, Lcom/e39/ak/e39ibus/app/b1/c$g;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/b1/c$g;-><init>(Lcom/e39/ak/e39ibus/app/b1/c;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/c;->A:Lcom/e39/ak/e39ibus/app/b1/c$g;

    .line 3
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

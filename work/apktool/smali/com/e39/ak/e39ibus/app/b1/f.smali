.class public Lcom/e39/ak/e39ibus/app/b1/f;
.super Ljava/lang/Object;
.source "DSPCoding.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/b1/f$f;,
        Lcom/e39/ak/e39ibus/app/b1/f$e;
    }
.end annotation


# static fields
.field public static final a:Ljava/lang/String;

.field public static final b:Ljava/lang/String;

.field public static final c:Ljava/lang/String;

.field public static final d:Ljava/lang/String;

.field public static final e:Ljava/lang/String;

.field public static final f:Ljava/lang/String;

.field public static g:Z

.field static h:I

.field static i:I

.field public static j:I


# instance fields
.field A:Z

.field private B:[I

.field private C:[I

.field final k:Ljava/lang/String;

.field final l:Ljava/lang/String;

.field m:Landroid/content/Context;

.field n:Lcom/e39/ak/e39ibus/app/b1/f$e;

.field o:I

.field p:Lcom/e39/ak/e39ibus/app/b1/f$f;

.field q:Ljava/lang/StringBuilder;

.field r:Z

.field s:Ljava/lang/StringBuilder;

.field public t:Z

.field public u:Ljava/lang/String;

.field v:Lcom/e39/ak/e39ibus/app/e1;

.field w:Z

.field x:Z

.field public y:Lcom/e39/ak/e39ibus/app/b1/d;

.field public z:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0x2d5e8ef538230125L    # 3.750354633441286E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/b1/f;->a:Ljava/lang/String;

    const-wide v0, 0x2d5e8eef38230125L    # 3.7503433974180346E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/b1/f;->b:Ljava/lang/String;

    const-wide v0, 0x2d5e8eda38230125L    # 3.750304071336655E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/b1/f;->c:Ljava/lang/String;

    const-wide v0, 0x2d5e8ece38230125L    # 3.7502815992901526E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/b1/f;->d:Ljava/lang/String;

    const-wide v0, 0x2d5e8eb738230125L    # 3.7502385278676895E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/b1/f;->e:Ljava/lang/String;

    const-wide v0, 0x2d5e8ea938230125L    # 3.750212310480103E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/b1/f;->f:Ljava/lang/String;

    const/4 v0, 0x0

    .line 1
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/b1/f;->g:Z

    const/4 v0, -0x1

    .line 2
    sput v0, Lcom/e39/ak/e39ibus/app/b1/f;->h:I

    .line 3
    sput v0, Lcom/e39/ak/e39ibus/app/b1/f;->i:I

    .line 4
    sput v0, Lcom/e39/ak/e39ibus/app/b1/f;->j:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide v0, 0x2d5e88d638230125L    # 3.7474201587021648E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->k:Ljava/lang/String;

    const-wide v0, 0x2d5e88bf38230125L    # 3.7473770872797016E-90

    .line 3
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->l:Ljava/lang/String;

    const/4 v0, 0x0

    .line 4
    iput v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->o:I

    .line 5
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->r:Z

    .line 6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->s:Ljava/lang/StringBuilder;

    .line 7
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->t:Z

    const-wide v1, 0x2d5e88aa38230125L    # 3.747337761198322E-90

    .line 8
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    .line 9
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->w:Z

    .line 10
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->x:Z

    .line 11
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->z:Z

    .line 12
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->A:Z

    const/4 v0, 0x7

    new-array v0, v0, [I

    .line 13
    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->B:[I

    const/4 v0, 0x6

    new-array v0, v0, [I

    .line 14
    fill-array-data v0, :array_1

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->C:[I

    .line 15
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    .line 16
    new-instance p1, Lcom/e39/ak/e39ibus/app/e1;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/e39/ak/e39ibus/app/e1;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->v:Lcom/e39/ak/e39ibus/app/e1;

    .line 17
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->q:Ljava/lang/StringBuilder;

    return-void

    nop

    :array_0
    .array-data 4
        0x3f
        0x5
        0x6a
        0x1c
        0x2
        0x2
        0x4c
    .end array-data

    :array_1
    .array-data 4
        0x3f
        0x4
        0x6a
        0x1c
        0x0
        0x4d
    .end array-data
.end method

.method static synthetic b(Lcom/e39/ak/e39ibus/app/b1/f;)[I
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->B:[I

    return-object p0
.end method

.method static synthetic c(Lcom/e39/ak/e39ibus/app/b1/f;)[I
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->C:[I

    return-object p0
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->v:Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {v0, p1}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    return-void
.end method

.method d()V
    .locals 3

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12003f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120040

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12058f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/b1/f$a;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/b1/f$a;-><init>(Lcom/e39/ak/e39ibus/app/b1/f;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 5
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12058e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/b1/f$b;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/b1/f$b;-><init>(Lcom/e39/ak/e39ibus/app/b1/f;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 6
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public e()V
    .locals 3

    .line 1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f120399

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12039a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12058f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/b1/f$c;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/b1/f$c;-><init>(Lcom/e39/ak/e39ibus/app/b1/f;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 5
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f12058e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/e39/ak/e39ibus/app/b1/f$d;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/b1/f$d;-><init>(Lcom/e39/ak/e39ibus/app/b1/f;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 6
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public f([I)I
    .locals 11

    .line 1
    sget v0, Lcom/e39/ak/e39ibus/app/b1/f;->j:I

    const/4 v1, 0x4

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v0, v2, :cond_1

    .line 2
    array-length v0, p1

    sub-int/2addr v0, v3

    :goto_0
    if-le v0, v1, :cond_0

    add-int/lit8 v4, v0, -0x1

    .line 3
    aget v4, p1, v4

    aput v4, p1, v0

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 4
    :cond_0
    sget v0, Lcom/e39/ak/e39ibus/app/b1/f;->i:I

    aput v0, p1, v1

    .line 5
    aget v0, p1, v1

    sput v0, Lcom/e39/ak/e39ibus/app/b1/f;->h:I

    :cond_1
    const-wide v4, 0x2d5e88a038230125L    # 3.7473190344929034E-90

    .line 6
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 7
    :goto_1
    array-length v6, p1

    if-ge v5, v6, :cond_3

    .line 8
    aget v6, p1, v5

    invoke-static {v6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v6

    .line 9
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-ne v7, v3, :cond_2

    .line 10
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v8, 0x2d5e88a338230125L    # 3.747324652504529E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 11
    :cond_2
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 12
    :cond_3
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/b1/f;->s:Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 13
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->s:Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5e889d38230125L    # 3.7473134164812778E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    iget-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->x:Z

    if-nez v0, :cond_14

    .line 15
    sget v0, Lcom/e39/ak/e39ibus/app/b1/f;->j:I

    const/16 v5, 0x9

    const/4 v6, -0x1

    const/4 v7, 0x3

    if-ne v0, v3, :cond_c

    .line 16
    sget v0, Lcom/e39/ak/e39ibus/app/b1/f;->h:I

    const/16 v8, 0x53

    if-ne v0, v8, :cond_15

    .line 17
    iput-boolean v3, p0, Lcom/e39/ak/e39ibus/app/b1/f;->r:Z

    .line 18
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->s:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v8, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    const-wide v9, 0x2d5e889f38230125L    # 3.7473171618223615E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p0, v0, v8, v9}, Lcom/e39/ak/e39ibus/app/b1/f;->k(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V

    .line 19
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->s:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    invoke-virtual {v0, v4, v8}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 20
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    const-wide v8, 0x2d5e888a38230125L    # 3.747277835740982E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v0, v8}, Lcom/e39/ak/e39ibus/app/b1/f;->j(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 21
    sput v6, Lcom/e39/ak/e39ibus/app/b1/f;->h:I

    const-wide v8, 0x2d5e8f7338230125L    # 3.7505905899295623E-90

    .line 22
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 23
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/b1/f;->d()V

    :cond_4
    const/16 v0, 0x11

    .line 24
    aget v0, p1, v0

    if-eqz v0, :cond_5

    .line 25
    iput-boolean v3, p0, Lcom/e39/ak/e39ibus/app/b1/f;->t:Z

    goto :goto_2

    .line 26
    :cond_5
    iput-boolean v4, p0, Lcom/e39/ak/e39ibus/app/b1/f;->t:Z

    :goto_2
    const/16 v0, 0x8

    .line 27
    aget v0, p1, v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    .line 28
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    if-ne v6, v3, :cond_6

    .line 29
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v8, 0x2d5e8f7238230125L    # 3.7505887172590204E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 30
    :cond_6
    aget v0, p1, v5

    .line 31
    invoke-static {v0, v3, v7}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v5

    if-ne v5, v3, :cond_7

    invoke-static {v0, v3, v2}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v5

    if-eq v5, v3, :cond_7

    const-wide v2, 0x2d5e8f6c38230125L    # 3.750577481235769E-90

    .line 32
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    goto/16 :goto_4

    .line 33
    :cond_7
    invoke-static {v0, v3, v7}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v5

    if-ne v5, v3, :cond_8

    invoke-static {v0, v3, v2}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v5

    if-ne v5, v3, :cond_8

    const-wide v2, 0x2d5e8f6638230125L    # 3.750566245212518E-90

    .line 34
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    goto/16 :goto_4

    .line 35
    :cond_8
    invoke-static {v0, v3, v3}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v5

    if-ne v5, v3, :cond_9

    invoke-static {v0, v3, v2}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v5

    if-eq v5, v3, :cond_9

    const-wide v2, 0x2d5e8f4d38230125L    # 3.750519428448971E-90

    .line 36
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    goto/16 :goto_4

    .line 37
    :cond_9
    invoke-static {v0, v3, v3}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v5

    if-ne v5, v3, :cond_a

    invoke-static {v0, v3, v2}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v5

    if-ne v5, v3, :cond_a

    const-wide v2, 0x2d5e8f4138230125L    # 3.7504969564024685E-90

    .line 38
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    goto/16 :goto_4

    .line 39
    :cond_a
    invoke-static {v0, v3, v4}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v5

    if-ne v5, v3, :cond_b

    invoke-static {v0, v3, v2}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v5

    if-eq v5, v3, :cond_b

    const-wide v2, 0x2d5e8f2e38230125L    # 3.750461375662173E-90

    .line 40
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    goto/16 :goto_4

    .line 41
    :cond_b
    invoke-static {v0, v3, v4}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v4

    if-ne v4, v3, :cond_15

    invoke-static {v0, v3, v2}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_15

    const-wide v2, 0x2d5e8f2038230125L    # 3.7504351582745865E-90

    .line 42
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    goto/16 :goto_4

    :cond_c
    if-ne v0, v2, :cond_15

    .line 43
    sget v0, Lcom/e39/ak/e39ibus/app/b1/f;->i:I

    sput v0, Lcom/e39/ak/e39ibus/app/b1/f;->h:I

    const/16 v8, 0x45

    if-ne v0, v8, :cond_15

    .line 44
    iput-boolean v3, p0, Lcom/e39/ak/e39ibus/app/b1/f;->r:Z

    .line 45
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->s:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v8, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    const-wide v9, 0x2d5e8f0f38230125L    # 3.7504033228753746E-90

    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p0, v0, v8, v9}, Lcom/e39/ak/e39ibus/app/b1/f;->k(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V

    .line 46
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->s:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    invoke-virtual {v0, v4, v8}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 47
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    const-wide v8, 0x2d5e8ffa38230125L    # 3.7508434004527157E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v0, v8}, Lcom/e39/ak/e39ibus/app/b1/f;->j(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v8, 0x2d5e8fe338230125L    # 3.7508003290302525E-90

    .line 48
    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 49
    invoke-virtual {p0}, Lcom/e39/ak/e39ibus/app/b1/f;->d()V

    .line 50
    :cond_d
    sput v6, Lcom/e39/ak/e39ibus/app/b1/f;->h:I

    const/16 v0, 0x12

    .line 51
    aget v0, p1, v0

    if-eqz v0, :cond_e

    .line 52
    iput-boolean v3, p0, Lcom/e39/ak/e39ibus/app/b1/f;->t:Z

    goto :goto_3

    .line 53
    :cond_e
    iput-boolean v4, p0, Lcom/e39/ak/e39ibus/app/b1/f;->t:Z

    .line 54
    :goto_3
    aget v0, p1, v5

    .line 55
    invoke-static {v0, v4, v7}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v5

    if-ne v5, v3, :cond_f

    invoke-static {v0, v4, v2}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v5

    if-eq v5, v3, :cond_f

    const-wide v2, 0x2d5e8fe238230125L    # 3.7507984563597106E-90

    .line 56
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    goto/16 :goto_4

    .line 57
    :cond_f
    invoke-static {v0, v4, v7}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v5

    if-ne v5, v3, :cond_10

    invoke-static {v0, v4, v2}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v5

    if-ne v5, v3, :cond_10

    const-wide v2, 0x2d5e8fd438230125L    # 3.7507722389721244E-90

    .line 58
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    goto :goto_4

    .line 59
    :cond_10
    invoke-static {v0, v4, v3}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v5

    if-ne v5, v3, :cond_11

    invoke-static {v0, v4, v2}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v5

    if-eq v5, v3, :cond_11

    const-wide v2, 0x2d5e8fc338230125L    # 3.7507404035729125E-90

    .line 60
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    goto :goto_4

    .line 61
    :cond_11
    invoke-static {v0, v4, v3}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v5

    if-ne v5, v3, :cond_12

    invoke-static {v0, v4, v2}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v5

    if-ne v5, v3, :cond_12

    const-wide v2, 0x2d5e8fb738230125L    # 3.75071793152641E-90

    .line 62
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    goto :goto_4

    .line 63
    :cond_12
    invoke-static {v0, v4, v4}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v5

    if-ne v5, v3, :cond_13

    invoke-static {v0, v4, v2}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v5

    if-eq v5, v3, :cond_13

    const-wide v2, 0x2d5e8f9c38230125L    # 3.7506673694217793E-90

    .line 64
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    goto :goto_4

    .line 65
    :cond_13
    invoke-static {v0, v4, v4}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v5

    if-ne v5, v3, :cond_15

    invoke-static {v0, v4, v2}, Lcom/e39/ak/e39ibus/app/o1;->D0(III)I

    move-result v0

    if-ne v0, v3, :cond_15

    const-wide v2, 0x2d5e8f9638230125L    # 3.750656133398528E-90

    .line 66
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    goto :goto_4

    .line 67
    :cond_14
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/b1/f;->g([I)Lcom/e39/ak/e39ibus/app/b1/d;

    .line 68
    :cond_15
    :goto_4
    aget p1, p1, v1

    return p1
.end method

.method g([I)Lcom/e39/ak/e39ibus/app/b1/d;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->y:Lcom/e39/ak/e39ibus/app/b1/d;

    sget v1, Lcom/e39/ak/e39ibus/app/b1/f;->i:I

    invoke-virtual {v0, p1, v1}, Lcom/e39/ak/e39ibus/app/b1/d;->b([II)Lcom/e39/ak/e39ibus/app/b1/d;

    move-result-object p1

    return-object p1
.end method

.method public h()V
    .locals 4

    .line 1
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-wide v2, 0x2d5e8e7938230125L    # 3.750122422294093E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    const v1, 0x7f1200e3

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/e39/ak/e39ibus/app/b1/f;->a(Ljava/lang/String;)V

    goto :goto_0

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    const v1, 0x7f120328

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/e39/ak/e39ibus/app/b1/f;->a(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public i([I)Lcom/e39/ak/e39ibus/app/b1/d;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/b1/f;->g([I)Lcom/e39/ak/e39ibus/app/b1/d;

    move-result-object p1

    return-object p1
.end method

.method public j(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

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

    const-wide v0, 0x2d5e8e6638230125L    # 3.7500868415537974E-90

    .line 4
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    if-eqz p1, :cond_0

    .line 5
    new-instance v0, Ljava/io/InputStreamReader;

    invoke-direct {v0, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 6
    new-instance p1, Ljava/io/BufferedReader;

    invoke-direct {p1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 7
    :goto_1
    :try_start_1
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 8
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5e8e6138230125L    # 3.750077478201088E-90

    .line 9
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 10
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 11
    :cond_0
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public k(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V
    .locals 7

    const-wide v0, 0x2d5e8e7d38230125L    # 3.7501299129762606E-90

    .line 1
    :try_start_0
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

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

    if-ge v2, v3, :cond_2

    .line 4
    aget-object v3, p1, v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x8

    if-le v3, v4, :cond_1

    .line 5
    sget v3, Lcom/e39/ak/e39ibus/app/b1/f;->j:I

    const/4 v5, 0x2

    if-ne v3, v5, :cond_0

    .line 6
    aget-object v3, p1, v2

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 7
    :cond_0
    aget-object v3, p1, v2

    aget-object v6, p1, v2

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v5

    invoke-virtual {v3, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    const-wide v3, 0x2d5e8e7f38230125L    # 3.7501336583173444E-90

    .line 8
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 9
    :cond_2
    new-instance p1, Ljava/io/OutputStreamWriter;

    invoke-virtual {p2, p3, v1}, Landroid/content/Context;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    .line 10
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 11
    invoke-virtual {p1}, Ljava/io/OutputStreamWriter;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/StringIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception p1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 12
    :goto_2
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 13
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    const p2, 0x7f120111

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/b1/f;->a(Ljava/lang/String;)V

    :goto_3
    return-void
.end method

.method public l(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->x:Z

    return-void
.end method

.method public m()V
    .locals 3

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->t:Z

    const-wide v1, 0x2d5e88a538230125L    # 3.747328397845613E-90

    .line 2
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->u:Ljava/lang/String;

    .line 3
    new-instance v1, Lcom/e39/ak/e39ibus/app/b1/f$e;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    invoke-direct {v1, p0, v2}, Lcom/e39/ak/e39ibus/app/b1/f$e;-><init>(Lcom/e39/ak/e39ibus/app/b1/f;Landroid/content/Context;)V

    iput-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->n:Lcom/e39/ak/e39ibus/app/b1/f$e;

    new-array v0, v0, [Ljava/lang/String;

    .line 4
    invoke-virtual {v1, v0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public n()V
    .locals 1

    .line 1
    new-instance v0, Lcom/e39/ak/e39ibus/app/b1/f$f;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/b1/f$f;-><init>(Lcom/e39/ak/e39ibus/app/b1/f;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/f;->p:Lcom/e39/ak/e39ibus/app/b1/f$f;

    .line 2
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public o(I)V
    .locals 14

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 1
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f110006

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v1

    goto :goto_0

    .line 2
    :cond_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f110007

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v1

    .line 3
    :goto_0
    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 4
    new-instance v1, Ljava/io/BufferedReader;

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 6
    :goto_1
    :try_start_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_2

    const/16 v6, 0x10

    .line 7
    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x2d5e8e5538230125L    # 3.7500550061545855E-90

    .line 8
    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    const-wide v8, 0x2d5e8e5738230125L    # 3.7500587514956693E-90

    invoke-static {v8, v9}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x8

    .line 9
    invoke-virtual {v5, v7}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v7, 0x30

    if-ne v5, v7, :cond_1

    if-eqz v4, :cond_1

    const/16 v5, 0x2f

    .line 10
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 11
    :cond_1
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 12
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 13
    :cond_2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-wide v4, 0x2d5e8e5638230125L    # 3.7500568788251274E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 14
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 15
    :goto_2
    array-length v6, v1

    if-ge v4, v6, :cond_10

    .line 16
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/b1/f;->g:Z

    .line 17
    iput v3, p0, Lcom/e39/ak/e39ibus/app/b1/f;->o:I

    .line 18
    :cond_3
    sget-boolean v5, Lcom/e39/ak/e39ibus/app/b1/f;->g:Z

    if-nez v5, :cond_e

    .line 19
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v6, 0x2d5e8e5038230125L    # 3.750045642801876E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v1, v4

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v6, 0x2d5e8e4538230125L    # 3.7500250434259155E-90

    invoke-static {v6, v7}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0xf

    const-wide/16 v7, 0x64

    const/4 v9, 0x4

    if-ne p1, v0, :cond_9

    .line 20
    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/o1;->i(Ljava/lang/String;)[I

    move-result-object v5

    .line 21
    array-length v10, v5

    add-int/lit8 v10, v10, -0x2

    aput v10, v5, v0

    add-int/lit8 v10, v4, 0x15

    const/16 v11, 0x21

    if-gt v10, v11, :cond_4

    .line 22
    aput v10, v5, v9

    :cond_4
    const/16 v10, 0xc

    if-le v4, v10, :cond_5

    add-int/lit8 v10, v4, 0x42

    add-int/lit8 v10, v10, -0x22

    add-int/lit8 v10, v10, 0x15

    .line 23
    aput v10, v5, v9

    .line 24
    :cond_5
    aget v9, v5, v9

    const/16 v10, 0x54

    if-ne v9, v10, :cond_6

    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->A0()Ljava/lang/String;

    move-result-object v9

    const-wide v10, 0x2d5e8e4638230125L    # 3.7500269160964574E-90

    invoke-static {v10, v11}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_6

    .line 25
    :try_start_1
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->A0()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/e39/ak/e39ibus/app/o1;->S(Ljava/lang/String;)[I

    move-result-object v9

    const/4 v10, 0x0

    .line 26
    :goto_3
    array-length v11, v9

    if-ge v10, v11, :cond_6

    add-int/lit8 v11, v10, 0x5

    .line 27
    aget v12, v9, v10

    aput v12, v5, v11
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    :catch_1
    move-exception v9

    .line 28
    invoke-virtual {v9}, Ljava/lang/Exception;->printStackTrace()V

    :cond_6
    const/4 v9, 0x0

    .line 29
    :goto_4
    array-length v10, v5

    if-ge v9, v10, :cond_8

    .line 30
    aget v10, v5, v9

    invoke-static {v10}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v10

    .line 31
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    if-ne v11, v0, :cond_7

    .line 32
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v12, 0x2d5e8e4138230125L    # 3.750017552743748E-90

    invoke-static {v12, v13}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 33
    :cond_7
    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    :cond_8
    const-wide v9, 0x2d5e8e4338230125L    # 3.7500212980848317E-90

    .line 34
    invoke-static {v9, v10}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 35
    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v5

    .line 36
    invoke-static {v5, v3}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 37
    :try_start_2
    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_5

    :catch_2
    move-exception v5

    .line 38
    invoke-virtual {v5}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 39
    :goto_5
    iget v5, p0, Lcom/e39/ak/e39ibus/app/b1/f;->o:I

    add-int/2addr v5, v0

    iput v5, p0, Lcom/e39/ak/e39ibus/app/b1/f;->o:I

    if-ne v5, v6, :cond_d

    .line 40
    iput v3, p0, Lcom/e39/ak/e39ibus/app/b1/f;->o:I

    goto :goto_7

    .line 41
    :cond_9
    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/o1;->i(Ljava/lang/String;)[I

    move-result-object v5

    .line 42
    array-length v10, v5

    add-int/lit8 v10, v10, -0x2

    aput v10, v5, v0

    if-eqz v4, :cond_a

    if-ne v4, v0, :cond_b

    :cond_a
    add-int/lit8 v10, v4, 0x2

    .line 43
    aput v10, v5, v9

    :cond_b
    if-le v4, v0, :cond_c

    add-int/lit8 v10, v4, 0x43

    .line 44
    aput v10, v5, v9

    .line 45
    :cond_c
    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/o1;->l0([I)[I

    move-result-object v5

    invoke-static {v5, v3}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 46
    :cond_d
    :try_start_3
    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_6

    :catch_3
    move-exception v5

    .line 47
    invoke-virtual {v5}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 48
    :goto_6
    iget v5, p0, Lcom/e39/ak/e39ibus/app/b1/f;->o:I

    add-int/2addr v5, v0

    iput v5, p0, Lcom/e39/ak/e39ibus/app/b1/f;->o:I

    if-ne v5, v6, :cond_3

    .line 49
    iput v3, p0, Lcom/e39/ak/e39ibus/app/b1/f;->o:I

    .line 50
    :cond_e
    :goto_7
    iget v5, p0, Lcom/e39/ak/e39ibus/app/b1/f;->o:I

    if-nez v5, :cond_f

    const/4 v5, 0x0

    goto :goto_8

    :cond_f
    const/4 v5, 0x1

    :goto_8
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_2

    :cond_10
    if-nez v5, :cond_11

    .line 51
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    const v0, 0x7f12046b

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/b1/f;->a(Ljava/lang/String;)V

    goto :goto_9

    .line 52
    :cond_11
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    const v0, 0x7f12046c

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/b1/f;->a(Ljava/lang/String;)V

    .line 53
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->B:[I

    invoke-static {p1, v3}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 54
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/f;->C:[I

    invoke-static {p1, v3}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    :goto_9
    return-void
.end method

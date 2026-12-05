.class Lcom/e39/ak/e39ibus/app/PrefsFragment$w1;
.super Ljava/lang/Object;
.source "PrefsFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/PrefsFragment;->v2([Ljava/lang/String;[I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:[Ljava/lang/String;

.field final synthetic c:[Ljava/lang/String;

.field final synthetic d:[I

.field final synthetic e:[Ljava/lang/String;

.field final synthetic f:[Ljava/lang/String;

.field final synthetic g:Lcom/e39/ak/e39ibus/app/PrefsFragment;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;[Ljava/lang/String;[Ljava/lang/String;[I[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$w1;->g:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$w1;->b:[Ljava/lang/String;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$w1;->c:[Ljava/lang/String;

    iput-object p4, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$w1;->d:[I

    iput-object p5, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$w1;->e:[Ljava/lang/String;

    iput-object p6, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$w1;->f:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .line 1
    sget p1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->p0:I

    if-nez p1, :cond_0

    const-wide v0, 0x2d5e42ce38230125L    # 3.713846921227396E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->q0:Ljava/lang/String;

    .line 3
    :cond_0
    sget p1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->p0:I

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$w1;->b:[Ljava/lang/String;

    array-length v1, v0

    if-ge p1, v1, :cond_2

    .line 4
    sget-object p1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->o0:[Ljava/lang/String;

    sget v0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->p0:I

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$w1;->c:[Ljava/lang/String;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$w1;->d:[I

    aget v3, v2, p2

    aget-object v1, v1, v3

    aput-object v1, p1, v0

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$w1;->e:[Ljava/lang/String;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$w1;->f:[Ljava/lang/String;

    aget v2, v2, p2

    aget-object v1, v1, v2

    aput-object v1, p1, v0

    .line 6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->q0:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5e42c938230125L    # 3.7138375578746867E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v0, Lcom/e39/ak/e39ibus/app/PrefsFragment;->p0:I

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5e42cb38230125L    # 3.7138413032157704E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$w1;->c:[Ljava/lang/String;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$w1;->d:[I

    aget p2, v1, p2

    aget-object p2, v0, p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->q0:Ljava/lang/String;

    .line 7
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$w1;->g:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/PrefsFragment;->u0:Lcom/e39/ak/e39ibus/app/e1;

    invoke-virtual {p2, p1}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    .line 8
    sget p1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->p0:I

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$w1;->b:[Ljava/lang/String;

    array-length p2, p2

    if-gt p1, p2, :cond_1

    .line 9
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p2, Lcom/e39/ak/e39ibus/app/PrefsFragment;->q0:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5e42c438230125L    # 3.7138281945219773E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->q0:Ljava/lang/String;

    .line 10
    :cond_1
    sget p1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->p0:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->p0:I

    goto :goto_0

    .line 11
    :cond_2
    array-length p2, v0

    if-le p1, p2, :cond_3

    const/4 p1, 0x0

    .line 12
    sput p1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->p0:I

    const-wide p1, 0x2d5e42c138230125L    # 3.7138225765103517E-90

    .line 13
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->q0:Ljava/lang/String;

    .line 14
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$w1;->g:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->u0:Lcom/e39/ak/e39ibus/app/e1;

    const-wide v0, 0x2d5e42c038230125L    # 3.71382070383981E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/e1;->c(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    add-int/lit8 p1, p1, 0x1

    .line 15
    sput p1, Lcom/e39/ak/e39ibus/app/PrefsFragment;->p0:I

    .line 16
    :goto_0
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    sget-object p2, Lcom/e39/ak/e39ibus/app/PrefsFragment;->q0:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

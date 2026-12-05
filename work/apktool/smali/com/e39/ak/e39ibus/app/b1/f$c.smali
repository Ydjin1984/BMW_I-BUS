.class Lcom/e39/ak/e39ibus/app/b1/f$c;
.super Ljava/lang/Object;
.source "DSPCoding.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/b1/f;->e()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/b1/f;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/b1/f;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/f$c;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/f$c;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    const-wide v0, 0x2d5e891838230125L    # 3.7475437549579286E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lcom/e39/ak/e39ibus/app/b1/f;->j(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5e890138230125L    # 3.7475006835354655E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    const v0, 0x7f120328

    if-nez p2, :cond_3

    .line 3
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/16 v1, 0xa

    if-le p2, v1, :cond_2

    const-wide v2, 0x2d5e890038230125L    # 3.7474988108649236E-90

    .line 4
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const-wide v2, 0x2d5e890238230125L    # 3.7475025562060073E-90

    .line 5
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    .line 6
    array-length v0, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 7
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v1, :cond_0

    .line 8
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v4, 0x2d5e89fd38230125L    # 3.7479725965120184E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5e89f438230125L    # 3.7479557424771415E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 9
    :cond_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/f$c;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    const-wide v1, 0x2d5e89f038230125L    # 3.747948251794974E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, p2, v0, v1}, Lcom/e39/ak/e39ibus/app/b1/f;->k(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V

    .line 10
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/f$c;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/e39/ak/e39ibus/app/b1/f;->w:Z

    .line 11
    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/b1/f;->n()V

    goto :goto_1

    .line 12
    :cond_2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/f$c;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/b1/f;->a(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/StringIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 13
    invoke-virtual {p1}, Ljava/lang/StringIndexOutOfBoundsException;->printStackTrace()V

    .line 14
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/f$c;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f12046b

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/b1/f;->a(Ljava/lang/String;)V

    goto :goto_1

    .line 15
    :cond_3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/f$c;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/b1/f;->a(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

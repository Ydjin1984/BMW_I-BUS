.class Lcom/e39/ak/e39ibus/app/b1/f$a;
.super Ljava/lang/Object;
.source "DSPCoding.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/b1/f;->d()V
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/f$a;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/f$a;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    const-wide v0, 0x2d5e895438230125L    # 3.7476561151904412E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lcom/e39/ak/e39ibus/app/b1/f;->j(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/16 v0, 0xa

    if-le p2, v0, :cond_2

    const-wide v1, 0x2d5e894338230125L    # 3.7476242797912293E-90

    .line 3
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const-wide v1, 0x2d5e893d38230125L    # 3.747613043767978E-90

    .line 4
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    .line 5
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    .line 6
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v0, :cond_0

    .line 7
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v4, 0x2d5e893c38230125L    # 3.747611171097436E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v3, 0x2d5e893738230125L    # 3.747601807744727E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 8
    :cond_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/f$a;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    const-wide v1, 0x2d5e893338230125L    # 3.7475943170625593E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, p2, v0, v1}, Lcom/e39/ak/e39ibus/app/b1/f;->k(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    .line 9
    :cond_2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/f$a;->b:Lcom/e39/ak/e39ibus/app/b1/f;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/b1/f;->m:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f120328

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/b1/f;->a(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

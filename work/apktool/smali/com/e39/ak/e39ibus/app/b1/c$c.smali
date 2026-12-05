.class Lcom/e39/ak/e39ibus/app/b1/c$c;
.super Ljava/lang/Object;
.source "CodingDataLCM.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/b1/c;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/b1/c;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/b1/c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/c$c;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 5

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/c$c;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    const-string v0, "LCM_CODING_DATA_BACKUP"

    invoke-virtual {p1, p2, v0}, Lcom/e39/ak/e39ibus/app/b1/c;->i(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, ""

    .line 2
    invoke-static {p1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const v1, 0x7f120328

    if-nez v0, :cond_3

    .line 3
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0xa

    if-le v0, v2, :cond_2

    const-string v0, "/"

    .line 4
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 5
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v3, p1, v1

    .line 6
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v2, :cond_0

    .line 7
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "3F00D009"

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "00/"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 8
    :cond_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/c$c;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    const-string v1, "LCM_LAST_CODING_DATA"

    invoke-virtual {p1, p2, v0, v1}, Lcom/e39/ak/e39ibus/app/b1/c;->j(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V

    .line 9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/c$c;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/e39/ak/e39ibus/app/b1/c;->B:Z

    .line 10
    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/b1/c;->l()V

    goto :goto_1

    .line 11
    :cond_2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/c$c;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/b1/c;->a(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/StringIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 12
    invoke-virtual {p1}, Ljava/lang/StringIndexOutOfBoundsException;->printStackTrace()V

    .line 13
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/c$c;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f12046b

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/b1/c;->a(Ljava/lang/String;)V

    goto :goto_1

    .line 14
    :cond_3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/c$c;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/b1/c;->a(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

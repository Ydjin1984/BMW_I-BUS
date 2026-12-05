.class Lcom/e39/ak/e39ibus/app/b1/c$a;
.super Ljava/lang/Object;
.source "CodingDataLCM.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/b1/c;->b()V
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/c$a;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 5

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/c$a;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    const-string v0, "LCM_LAST_CODING_DATA"

    invoke-virtual {p1, p2, v0}, Lcom/e39/ak/e39ibus/app/b1/c;->i(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/16 v0, 0xa

    if-le p2, v0, :cond_2

    const-string p2, "/"

    .line 3
    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 4
    array-length p2, p1

    const/4 v1, 0x0

    const-string v2, ""

    :goto_0
    if-ge v1, p2, :cond_1

    aget-object v3, p1, v1

    .line 5
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v0, :cond_0

    .line 6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "3F00D009"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "00/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 7
    :cond_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/c$a;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    const-string v0, "LCM_CODING_DATA_BACKUP"

    invoke-virtual {p1, v2, p2, v0}, Lcom/e39/ak/e39ibus/app/b1/c;->j(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    .line 8
    :cond_2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/c$a;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f120328

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/b1/c;->a(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

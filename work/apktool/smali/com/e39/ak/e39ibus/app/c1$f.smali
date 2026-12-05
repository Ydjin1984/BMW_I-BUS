.class Lcom/e39/ak/e39ibus/app/c1$f;
.super Ljava/lang/Object;
.source "CodingFragment.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/c1;->e2()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/c1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/c1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$f;->b:Lcom/e39/ak/e39ibus/app/c1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 2
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "0"

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/16 v2, 0xff

    if-nez v0, :cond_0

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1$f;->b:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    mul-int/lit16 v1, v1, 0xff

    div-int/lit8 v1, v1, 0x64

    add-int/lit16 v1, v1, 0x80

    iput v1, v0, Lcom/e39/ak/e39ibus/app/b1/c;->m:I

    goto :goto_0

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1$f;->b:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iput v1, v0, Lcom/e39/ak/e39ibus/app/b1/c;->m:I

    .line 5
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1$f;->b:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v0, v0, Lcom/e39/ak/e39ibus/app/b1/c;->m:I

    if-eqz v0, :cond_2

    add-int/lit8 v0, v0, -0x80

    mul-int/lit8 v0, v0, 0x64

    .line 6
    div-int/2addr v0, v2

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v0, v1, :cond_2

    sget v0, Lcom/e39/ak/e39ibus/app/o1;->z3:I

    if-eq v0, v2, :cond_2

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/c1$f;->b:Lcom/e39/ak/e39ibus/app/c1;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    mul-int/lit16 p1, p1, 0xff

    div-int/lit8 p1, p1, 0x64

    add-int/lit16 p1, p1, 0x80

    add-int/lit8 p1, p1, 0x1

    iput p1, v0, Lcom/e39/ak/e39ibus/app/b1/c;->m:I

    goto :goto_1

    .line 8
    :cond_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/c1$f;->b:Lcom/e39/ak/e39ibus/app/c1;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/c1;->z0:Lcom/e39/ak/e39ibus/app/b1/c;

    iput v1, p1, Lcom/e39/ak/e39ibus/app/b1/c;->m:I

    :cond_2
    :goto_1
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

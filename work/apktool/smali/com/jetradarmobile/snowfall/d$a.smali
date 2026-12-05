.class public final Lcom/jetradarmobile/snowfall/d$a;
.super Ljava/lang/Object;
.source "Snowflake.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jetradarmobile/snowfall/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field private final a:I

.field private final b:I

.field private final c:Landroid/graphics/Bitmap;

.field private final d:I

.field private final e:I

.field private final f:I

.field private final g:I

.field private final h:I

.field private final i:I

.field private final j:I

.field private final k:Z

.field private final l:Z


# direct methods
.method public constructor <init>(IILandroid/graphics/Bitmap;IIIIIIIZZ)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/jetradarmobile/snowfall/d$a;->a:I

    iput p2, p0, Lcom/jetradarmobile/snowfall/d$a;->b:I

    iput-object p3, p0, Lcom/jetradarmobile/snowfall/d$a;->c:Landroid/graphics/Bitmap;

    iput p4, p0, Lcom/jetradarmobile/snowfall/d$a;->d:I

    iput p5, p0, Lcom/jetradarmobile/snowfall/d$a;->e:I

    iput p6, p0, Lcom/jetradarmobile/snowfall/d$a;->f:I

    iput p7, p0, Lcom/jetradarmobile/snowfall/d$a;->g:I

    iput p8, p0, Lcom/jetradarmobile/snowfall/d$a;->h:I

    iput p9, p0, Lcom/jetradarmobile/snowfall/d$a;->i:I

    iput p10, p0, Lcom/jetradarmobile/snowfall/d$a;->j:I

    iput-boolean p11, p0, Lcom/jetradarmobile/snowfall/d$a;->k:Z

    iput-boolean p12, p0, Lcom/jetradarmobile/snowfall/d$a;->l:Z

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/jetradarmobile/snowfall/d$a;->e:I

    return v0
.end method

.method public final b()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/jetradarmobile/snowfall/d$a;->d:I

    return v0
.end method

.method public final c()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/jetradarmobile/snowfall/d$a;->l:Z

    return v0
.end method

.method public final d()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/jetradarmobile/snowfall/d$a;->f:I

    return v0
.end method

.method public final e()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/jetradarmobile/snowfall/d$a;->k:Z

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-eq p0, p1, :cond_c

    instance-of v1, p1, Lcom/jetradarmobile/snowfall/d$a;

    const/4 v2, 0x0

    if-eqz v1, :cond_b

    check-cast p1, Lcom/jetradarmobile/snowfall/d$a;

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->a:I

    iget v3, p1, Lcom/jetradarmobile/snowfall/d$a;->a:I

    if-ne v1, v3, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_b

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->b:I

    iget v3, p1, Lcom/jetradarmobile/snowfall/d$a;->b:I

    if-ne v1, v3, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    if-eqz v1, :cond_b

    iget-object v1, p0, Lcom/jetradarmobile/snowfall/d$a;->c:Landroid/graphics/Bitmap;

    iget-object v3, p1, Lcom/jetradarmobile/snowfall/d$a;->c:Landroid/graphics/Bitmap;

    invoke-static {v1, v3}, Le/t/d/i;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->d:I

    iget v3, p1, Lcom/jetradarmobile/snowfall/d$a;->d:I

    if-ne v1, v3, :cond_2

    const/4 v1, 0x1

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    if-eqz v1, :cond_b

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->e:I

    iget v3, p1, Lcom/jetradarmobile/snowfall/d$a;->e:I

    if-ne v1, v3, :cond_3

    const/4 v1, 0x1

    goto :goto_3

    :cond_3
    const/4 v1, 0x0

    :goto_3
    if-eqz v1, :cond_b

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->f:I

    iget v3, p1, Lcom/jetradarmobile/snowfall/d$a;->f:I

    if-ne v1, v3, :cond_4

    const/4 v1, 0x1

    goto :goto_4

    :cond_4
    const/4 v1, 0x0

    :goto_4
    if-eqz v1, :cond_b

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->g:I

    iget v3, p1, Lcom/jetradarmobile/snowfall/d$a;->g:I

    if-ne v1, v3, :cond_5

    const/4 v1, 0x1

    goto :goto_5

    :cond_5
    const/4 v1, 0x0

    :goto_5
    if-eqz v1, :cond_b

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->h:I

    iget v3, p1, Lcom/jetradarmobile/snowfall/d$a;->h:I

    if-ne v1, v3, :cond_6

    const/4 v1, 0x1

    goto :goto_6

    :cond_6
    const/4 v1, 0x0

    :goto_6
    if-eqz v1, :cond_b

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->i:I

    iget v3, p1, Lcom/jetradarmobile/snowfall/d$a;->i:I

    if-ne v1, v3, :cond_7

    const/4 v1, 0x1

    goto :goto_7

    :cond_7
    const/4 v1, 0x0

    :goto_7
    if-eqz v1, :cond_b

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->j:I

    iget v3, p1, Lcom/jetradarmobile/snowfall/d$a;->j:I

    if-ne v1, v3, :cond_8

    const/4 v1, 0x1

    goto :goto_8

    :cond_8
    const/4 v1, 0x0

    :goto_8
    if-eqz v1, :cond_b

    iget-boolean v1, p0, Lcom/jetradarmobile/snowfall/d$a;->k:Z

    iget-boolean v3, p1, Lcom/jetradarmobile/snowfall/d$a;->k:Z

    if-ne v1, v3, :cond_9

    const/4 v1, 0x1

    goto :goto_9

    :cond_9
    const/4 v1, 0x0

    :goto_9
    if-eqz v1, :cond_b

    iget-boolean v1, p0, Lcom/jetradarmobile/snowfall/d$a;->l:Z

    iget-boolean p1, p1, Lcom/jetradarmobile/snowfall/d$a;->l:Z

    if-ne v1, p1, :cond_a

    const/4 p1, 0x1

    goto :goto_a

    :cond_a
    const/4 p1, 0x0

    :goto_a
    if-eqz p1, :cond_b

    goto :goto_b

    :cond_b
    return v2

    :cond_c
    :goto_b
    return v0
.end method

.method public final f()Landroid/graphics/Bitmap;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/jetradarmobile/snowfall/d$a;->c:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final g()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/jetradarmobile/snowfall/d$a;->b:I

    return v0
.end method

.method public final h()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/jetradarmobile/snowfall/d$a;->a:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/jetradarmobile/snowfall/d$a;->a:I

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->b:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/jetradarmobile/snowfall/d$a;->c:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->d:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->e:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->f:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->g:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->h:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->i:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->j:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/jetradarmobile/snowfall/d$a;->k:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    :cond_1
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/jetradarmobile/snowfall/d$a;->l:Z

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    move v2, v1

    :goto_1
    add-int/2addr v0, v2

    return v0
.end method

.method public final i()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/jetradarmobile/snowfall/d$a;->h:I

    return v0
.end method

.method public final j()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/jetradarmobile/snowfall/d$a;->g:I

    return v0
.end method

.method public final k()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/jetradarmobile/snowfall/d$a;->j:I

    return v0
.end method

.method public final l()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/jetradarmobile/snowfall/d$a;->i:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Params(parentWidth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", parentHeight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", image="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/jetradarmobile/snowfall/d$a;->c:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", alphaMin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", alphaMax="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->e:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", angleMax="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->f:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sizeMinInPx="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->g:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sizeMaxInPx="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->h:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", speedMin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->i:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", speedMax="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/jetradarmobile/snowfall/d$a;->j:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", fadingEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/jetradarmobile/snowfall/d$a;->k:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", alreadyFalling="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/jetradarmobile/snowfall/d$a;->l:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

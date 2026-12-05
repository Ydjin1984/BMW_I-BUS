.class public final Le/y/d$a;
.super Ljava/lang/Object;
.source "Strings.kt"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Le/y/d;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Le/v/c;",
        ">;"
    }
.end annotation


# instance fields
.field private b:I

.field private c:I

.field private d:I

.field private e:Le/v/c;

.field private f:I

.field final synthetic g:Le/y/d;


# direct methods
.method constructor <init>(Le/y/d;)V
    .locals 2

    iput-object p1, p0, Le/y/d$a;->g:Le/y/d;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 2
    iput v0, p0, Le/y/d$a;->b:I

    .line 3
    invoke-static {p1}, Le/y/d;->d(Le/y/d;)I

    move-result v0

    invoke-static {p1}, Le/y/d;->b(Le/y/d;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Le/v/d;->c(III)I

    move-result p1

    iput p1, p0, Le/y/d$a;->c:I

    .line 4
    iput p1, p0, Le/y/d$a;->d:I

    return-void
.end method

.method private final a()V
    .locals 6

    .line 1
    iget v0, p0, Le/y/d$a;->d:I

    const/4 v1, 0x0

    if-gez v0, :cond_0

    .line 2
    iput v1, p0, Le/y/d$a;->b:I

    const/4 v0, 0x0

    .line 3
    iput-object v0, p0, Le/y/d$a;->e:Le/v/c;

    goto/16 :goto_1

    .line 4
    :cond_0
    iget-object v0, p0, Le/y/d$a;->g:Le/y/d;

    invoke-static {v0}, Le/y/d;->c(Le/y/d;)I

    move-result v0

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-lez v0, :cond_1

    iget v0, p0, Le/y/d$a;->f:I

    add-int/2addr v0, v3

    iput v0, p0, Le/y/d$a;->f:I

    iget-object v4, p0, Le/y/d$a;->g:Le/y/d;

    invoke-static {v4}, Le/y/d;->c(Le/y/d;)I

    move-result v4

    if-ge v0, v4, :cond_2

    :cond_1
    iget v0, p0, Le/y/d$a;->d:I

    iget-object v4, p0, Le/y/d$a;->g:Le/y/d;

    invoke-static {v4}, Le/y/d;->b(Le/y/d;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-le v0, v4, :cond_3

    .line 5
    :cond_2
    new-instance v0, Le/v/c;

    iget v1, p0, Le/y/d$a;->c:I

    iget-object v4, p0, Le/y/d$a;->g:Le/y/d;

    invoke-static {v4}, Le/y/d;->b(Le/y/d;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v4}, Le/y/p;->o(Ljava/lang/CharSequence;)I

    move-result v4

    invoke-direct {v0, v1, v4}, Le/v/c;-><init>(II)V

    iput-object v0, p0, Le/y/d$a;->e:Le/v/c;

    .line 6
    iput v2, p0, Le/y/d$a;->d:I

    goto :goto_0

    .line 7
    :cond_3
    iget-object v0, p0, Le/y/d$a;->g:Le/y/d;

    invoke-static {v0}, Le/y/d;->a(Le/y/d;)Le/t/c/p;

    move-result-object v0

    iget-object v4, p0, Le/y/d$a;->g:Le/y/d;

    invoke-static {v4}, Le/y/d;->b(Le/y/d;)Ljava/lang/CharSequence;

    move-result-object v4

    iget v5, p0, Le/y/d$a;->d:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v4, v5}, Le/t/c/p;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le/i;

    if-nez v0, :cond_4

    .line 8
    new-instance v0, Le/v/c;

    iget v1, p0, Le/y/d$a;->c:I

    iget-object v4, p0, Le/y/d$a;->g:Le/y/d;

    invoke-static {v4}, Le/y/d;->b(Le/y/d;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v4}, Le/y/p;->o(Ljava/lang/CharSequence;)I

    move-result v4

    invoke-direct {v0, v1, v4}, Le/v/c;-><init>(II)V

    iput-object v0, p0, Le/y/d$a;->e:Le/v/c;

    .line 9
    iput v2, p0, Le/y/d$a;->d:I

    goto :goto_0

    .line 10
    :cond_4
    invoke-virtual {v0}, Le/i;->a()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {v0}, Le/i;->c()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 11
    iget v4, p0, Le/y/d$a;->c:I

    invoke-static {v4, v2}, Le/v/d;->e(II)Le/v/c;

    move-result-object v4

    iput-object v4, p0, Le/y/d$a;->e:Le/v/c;

    add-int/2addr v2, v0

    .line 12
    iput v2, p0, Le/y/d$a;->c:I

    if-nez v0, :cond_5

    const/4 v1, 0x1

    :cond_5
    add-int/2addr v2, v1

    .line 13
    iput v2, p0, Le/y/d$a;->d:I

    .line 14
    :goto_0
    iput v3, p0, Le/y/d$a;->b:I

    :goto_1
    return-void
.end method


# virtual methods
.method public b()Le/v/c;
    .locals 3

    .line 1
    iget v0, p0, Le/y/d$a;->b:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 2
    invoke-direct {p0}, Le/y/d$a;->a()V

    .line 3
    :cond_0
    iget v0, p0, Le/y/d$a;->b:I

    if-eqz v0, :cond_1

    .line 4
    iget-object v0, p0, Le/y/d$a;->e:Le/v/c;

    const-string v2, "null cannot be cast to non-null type kotlin.ranges.IntRange"

    invoke-static {v0, v2}, Le/t/d/i;->d(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 5
    iput-object v2, p0, Le/y/d$a;->e:Le/v/c;

    .line 6
    iput v1, p0, Le/y/d$a;->b:I

    return-object v0

    .line 7
    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public hasNext()Z
    .locals 2

    .line 1
    iget v0, p0, Le/y/d$a;->b:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 2
    invoke-direct {p0}, Le/y/d$a;->a()V

    .line 3
    :cond_0
    iget v0, p0, Le/y/d$a;->b:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 1

    .line 1
    invoke-virtual {p0}, Le/y/d$a;->b()Le/v/c;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .locals 2

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Operation is not supported for read-only collection"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

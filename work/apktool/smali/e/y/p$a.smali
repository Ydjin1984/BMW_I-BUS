.class final Le/y/p$a;
.super Le/t/d/j;
.source "Strings.kt"

# interfaces
.implements Le/t/c/p;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Le/y/p;->B(Ljava/lang/CharSequence;[Ljava/lang/String;IZI)Le/x/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Le/t/d/j;",
        "Le/t/c/p<",
        "Ljava/lang/CharSequence;",
        "Ljava/lang/Integer;",
        "Le/i<",
        "+",
        "Ljava/lang/Integer;",
        "+",
        "Ljava/lang/Integer;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic d:Z


# direct methods
.method constructor <init>(Ljava/util/List;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    iput-object p1, p0, Le/y/p$a;->c:Ljava/util/List;

    iput-boolean p2, p0, Le/y/p$a;->d:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Le/t/d/j;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/CharSequence;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Le/y/p$a;->g(Ljava/lang/CharSequence;I)Le/i;

    move-result-object p1

    return-object p1
.end method

.method public final g(Ljava/lang/CharSequence;I)Le/i;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "I)",
            "Le/i<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const-string v0, "$this$$receiver"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Le/y/p$a;->c:Ljava/util/List;

    iget-boolean v1, p0, Le/y/p$a;->d:Z

    const/4 v2, 0x0

    invoke-static {p1, v0, p2, v1, v2}, Le/y/p;->k(Ljava/lang/CharSequence;Ljava/util/Collection;IZZ)Le/i;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Le/i;->d()Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1}, Le/i;->f()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2, p1}, Le/k;->a(Ljava/lang/Object;Ljava/lang/Object;)Le/i;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

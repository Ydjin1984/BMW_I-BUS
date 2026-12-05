.class final Lorg/acra/data/b$a;
.super Le/t/d/j;
.source "CrashReportData.kt"

# interfaces
.implements Le/t/c/l;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/acra/data/b;->o()Ljava/util/Map;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Le/t/d/j;",
        "Le/t/c/l<",
        "Ljava/lang/String;",
        "Le/i<",
        "+",
        "Ljava/lang/String;",
        "+",
        "Ljava/lang/Object;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic c:Lorg/acra/data/b;


# direct methods
.method constructor <init>(Lorg/acra/data/b;)V
    .locals 0

    iput-object p1, p0, Lorg/acra/data/b$a;->c:Lorg/acra/data/b;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Le/t/d/j;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic f(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lorg/acra/data/b$a;->g(Ljava/lang/String;)Le/i;

    move-result-object p1

    return-object p1
.end method

.method public final g(Ljava/lang/String;)Le/i;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Le/i<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/acra/data/b$a;->c:Lorg/acra/data/b;

    const-string v1, "it"

    invoke-static {p1, v1}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lorg/acra/data/b;->a(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Le/k;->a(Ljava/lang/Object;Ljava/lang/Object;)Le/i;

    move-result-object p1

    return-object p1
.end method

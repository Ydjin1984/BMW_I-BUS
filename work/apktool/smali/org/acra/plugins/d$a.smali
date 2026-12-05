.class final Lorg/acra/plugins/d$a;
.super Le/t/d/j;
.source "ServicePluginLoader.kt"

# interfaces
.implements Le/t/c/l;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/acra/plugins/d;->e(Lorg/acra/config/f;Ljava/lang/Class;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Le/t/d/j;",
        "Le/t/c/l<",
        "TT;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic c:Lorg/acra/config/f;


# direct methods
.method constructor <init>(Lorg/acra/config/f;)V
    .locals 0

    iput-object p1, p0, Lorg/acra/plugins/d$a;->c:Lorg/acra/config/f;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Le/t/d/j;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic f(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lorg/acra/plugins/b;

    invoke-virtual {p0, p1}, Lorg/acra/plugins/d$a;->g(Lorg/acra/plugins/b;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public final g(Lorg/acra/plugins/b;)Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Ljava/lang/Boolean;"
        }
    .end annotation

    const-string v0, "it"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lorg/acra/plugins/d$a;->c:Lorg/acra/config/f;

    invoke-interface {p1, v0}, Lorg/acra/plugins/b;->enabled(Lorg/acra/config/f;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.class final Lcom/github/anastr/speedviewlib/a$g;
.super Le/t/d/j;
.source "Gauge.kt"

# interfaces
.implements Le/t/c/l;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/github/anastr/speedviewlib/a;->setSpeedometerWidth(F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Le/t/d/j;",
        "Le/t/c/l<",
        "Lcom/github/anastr/speedviewlib/e/a;",
        "Le/o;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic c:F


# direct methods
.method constructor <init>(F)V
    .locals 0

    iput p1, p0, Lcom/github/anastr/speedviewlib/a$g;->c:F

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Le/t/d/j;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic f(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/github/anastr/speedviewlib/e/a;

    invoke-virtual {p0, p1}, Lcom/github/anastr/speedviewlib/a$g;->g(Lcom/github/anastr/speedviewlib/e/a;)V

    sget-object p1, Le/o;->a:Le/o;

    return-object p1
.end method

.method public final g(Lcom/github/anastr/speedviewlib/e/a;)V
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget v0, p0, Lcom/github/anastr/speedviewlib/a$g;->c:F

    invoke-virtual {p1, v0}, Lcom/github/anastr/speedviewlib/e/a;->o(F)V

    return-void
.end method

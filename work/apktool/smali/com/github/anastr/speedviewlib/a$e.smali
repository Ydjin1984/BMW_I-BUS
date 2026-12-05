.class final Lcom/github/anastr/speedviewlib/a$e;
.super Le/t/d/j;
.source "Gauge.kt"

# interfaces
.implements Le/t/c/l;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/github/anastr/speedviewlib/a;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Le/t/d/j;",
        "Le/t/c/l<",
        "Ljava/lang/Float;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic c:Lcom/github/anastr/speedviewlib/a;


# direct methods
.method constructor <init>(Lcom/github/anastr/speedviewlib/a;)V
    .locals 0

    iput-object p1, p0, Lcom/github/anastr/speedviewlib/a$e;->c:Lcom/github/anastr/speedviewlib/a;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Le/t/d/j;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic f(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/github/anastr/speedviewlib/a$e;->g(F)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final g(F)Ljava/lang/String;
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/github/anastr/speedviewlib/a$e;->c:Lcom/github/anastr/speedviewlib/a;

    invoke-virtual {v0}, Lcom/github/anastr/speedviewlib/a;->getLocale()Ljava/util/Locale;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v2, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string v1, "%.1f"

    invoke-static {v0, v1, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "java.lang.String.format(locale, this, *args)"

    invoke-static {p1, v0}, Le/t/d/i;->b(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

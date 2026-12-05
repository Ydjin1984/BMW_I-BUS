.class final Lcom/github/anastr/speedviewlib/c$c;
.super Le/t/d/j;
.source "Speedometer.kt"

# interfaces
.implements Le/t/c/p;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/github/anastr/speedviewlib/c;->u(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Le/t/d/j;",
        "Le/t/c/p<",
        "Ljava/lang/Integer;",
        "Ljava/lang/Float;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic c:Lcom/github/anastr/speedviewlib/c;


# direct methods
.method constructor <init>(Lcom/github/anastr/speedviewlib/c;)V
    .locals 0

    iput-object p1, p0, Lcom/github/anastr/speedviewlib/c$c;->c:Lcom/github/anastr/speedviewlib/c;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Le/t/d/j;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/github/anastr/speedviewlib/c$c;->g(IF)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final g(IF)Ljava/lang/String;
    .locals 3

    .line 1
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/c$c;->c:Lcom/github/anastr/speedviewlib/c;

    invoke-virtual {p1}, Lcom/github/anastr/speedviewlib/a;->getLocale()Ljava/util/Locale;

    move-result-object p1

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    const/4 v2, 0x0

    aput-object p2, v1, v2

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p2

    const-string v0, "%.1f"

    invoke-static {p1, v0, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "java.lang.String.format(locale, this, *args)"

    invoke-static {p1, p2}, Le/t/d/i;->b(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

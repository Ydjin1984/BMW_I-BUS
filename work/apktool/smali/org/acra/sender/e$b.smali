.class final Lorg/acra/sender/e$b;
.super Le/t/d/j;
.source "ReportDistributor.kt"

# interfaces
.implements Le/t/c/l;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/acra/sender/e;->c(Lorg/acra/data/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Le/t/d/j;",
        "Le/t/c/l<",
        "Lorg/acra/config/n$a;",
        "Ljava/lang/CharSequence;",
        ">;"
    }
.end annotation


# static fields
.field public static final c:Lorg/acra/sender/e$b;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lorg/acra/sender/e$b;

    invoke-direct {v0}, Lorg/acra/sender/e$b;-><init>()V

    sput-object v0, Lorg/acra/sender/e$b;->c:Lorg/acra/sender/e$b;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Le/t/d/j;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic f(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lorg/acra/config/n$a;

    invoke-virtual {p0, p1}, Lorg/acra/sender/e$b;->g(Lorg/acra/config/n$a;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

.method public final g(Lorg/acra/config/n$a;)Ljava/lang/CharSequence;
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p1}, Lorg/acra/config/n$a;->b()Lorg/acra/sender/g;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "it.sender.javaClass.name"

    invoke-static {p1, v0}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

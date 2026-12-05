.class final Lorg/acra/sender/e$a;
.super Le/t/d/j;
.source "ReportDistributor.kt"

# interfaces
.implements Le/t/c/a;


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
        "Le/t/c/a<",
        "Lorg/acra/config/n;",
        ">;"
    }
.end annotation


# static fields
.field public static final c:Lorg/acra/sender/e$a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lorg/acra/sender/e$a;

    invoke-direct {v0}, Lorg/acra/sender/e$a;-><init>()V

    sput-object v0, Lorg/acra/sender/e$a;->c:Lorg/acra/sender/e$a;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Le/t/d/j;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic a()Ljava/lang/Object;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/acra/sender/e$a;->g()Lorg/acra/config/n;

    move-result-object v0

    return-object v0
.end method

.method public final g()Lorg/acra/config/n;
    .locals 1

    .line 1
    new-instance v0, Lorg/acra/config/h;

    invoke-direct {v0}, Lorg/acra/config/h;-><init>()V

    return-object v0
.end method

.class final Lorg/acra/collector/ConfigurationCollector$c;
.super Le/t/d/j;
.source "ConfigurationCollector.kt"

# interfaces
.implements Le/t/c/l;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/acra/collector/ConfigurationCollector;->getValueArrays()Ljava/util/Map;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Le/t/d/j;",
        "Le/t/c/l<",
        "Lorg/acra/collector/ConfigurationCollector$Prefix;",
        "Landroid/util/SparseArray<",
        "Ljava/lang/String;",
        ">;>;"
    }
.end annotation


# static fields
.field public static final c:Lorg/acra/collector/ConfigurationCollector$c;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lorg/acra/collector/ConfigurationCollector$c;

    invoke-direct {v0}, Lorg/acra/collector/ConfigurationCollector$c;-><init>()V

    sput-object v0, Lorg/acra/collector/ConfigurationCollector$c;->c:Lorg/acra/collector/ConfigurationCollector$c;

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
    check-cast p1, Lorg/acra/collector/ConfigurationCollector$Prefix;

    invoke-virtual {p0, p1}, Lorg/acra/collector/ConfigurationCollector$c;->g(Lorg/acra/collector/ConfigurationCollector$Prefix;)Landroid/util/SparseArray;

    move-result-object p1

    return-object p1
.end method

.method public final g(Lorg/acra/collector/ConfigurationCollector$Prefix;)Landroid/util/SparseArray;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/acra/collector/ConfigurationCollector$Prefix;",
            ")",
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    return-object p1
.end method

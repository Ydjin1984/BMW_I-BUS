.class final Lcom/jetradarmobile/snowfall/c$a;
.super Le/t/d/j;
.source "Randomizer.kt"

# interfaces
.implements Le/t/c/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jetradarmobile/snowfall/c;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Le/t/d/j;",
        "Le/t/c/a<",
        "Ljava/util/Random;",
        ">;"
    }
.end annotation


# static fields
.field public static final c:Lcom/jetradarmobile/snowfall/c$a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/jetradarmobile/snowfall/c$a;

    invoke-direct {v0}, Lcom/jetradarmobile/snowfall/c$a;-><init>()V

    sput-object v0, Lcom/jetradarmobile/snowfall/c$a;->c:Lcom/jetradarmobile/snowfall/c$a;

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
    invoke-virtual {p0}, Lcom/jetradarmobile/snowfall/c$a;->g()Ljava/util/Random;

    move-result-object v0

    return-object v0
.end method

.method public final g()Ljava/util/Random;
    .locals 1

    .line 1
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    return-object v0
.end method
